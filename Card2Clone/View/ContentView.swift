//
//  ContentView.swift
//  Card2Clone
//

import SwiftUI
import UIKit

struct ContentView: View {
    @StateObject private var vm = LoadingViewModel()
    @State private var detectTask: Task<Void, Never>?
    @State private var elapsed: Int = 0
    @State private var timer: Timer?
    private var sampleUIImage: UIImage? {
         UIImage(named: "nibiru")
    }
    var body: some View {
//        NavigationStack {
            ZStack {
                ScrollView {
                    VStack(alignment: .leading, spacing: 14) {
                        previewSection

                        Button {
                            startDetect()
                        } label: {
                            HStack(spacing: 10) {
                                Text("Detect")
                            }
                            .frame(maxWidth: .infinity)
                        }
                        .buttonStyle(.borderedProminent)
                        .disabled(vm.isLoading || sampleUIImage == nil)

                        if sampleUIImage == nil {
                            Text("Không tìm thấy ảnh")
                                .foregroundStyle(.red)
                                .font(.callout)
                        }

                        resultSection
                    }
                    .padding()
                }

                // Loading overlay cho API chậm
                if vm.isLoading {
                    loadingOverlay
                        .transition(.opacity)
                }
            }
            .navigationTitle("Card Detect")
            .alert("Error", isPresented: $vm.isShowError) {
                Button("OK", role: .cancel) {}
            } message: {
                Text(vm.errorMessage ?? "Please try again")
            }
            .onDisappear {
                stopTimer()
                detectTask?.cancel()
            }
//        }
    }

    // MARK: - Actions

    private func startDetect() {
        guard let img = sampleUIImage else { return }

        // Cancel task cũ (nếu có)
        detectTask?.cancel()

        elapsed = 0
        startTimer()

        detectTask = Task {
            // Nếu task bị cancel trước khi gọi API
            guard !Task.isCancelled else { return }

            await vm.identifyCard(capturedImage: img)

            // Nếu call xong (thành công hoặc fail) thì dừng timer
            await MainActor.run {
                stopTimer()
            }
        }
    }

    private func cancelDetect() {
        detectTask?.cancel()
        detectTask = nil
        stopTimer()

        // Tuỳ bạn: nếu LoadingViewModel không tự tắt isLoading khi cancel,
        // bạn có thể thêm 1 hàm trong VM để reset state.
        // Ở đây mình chỉ dừng UI timer.
    }

    private func startTimer() {
        stopTimer()
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { _ in
            elapsed += 1
        }
    }
    


    private func stopTimer() {
        timer?.invalidate()
        timer = nil
    }

    // MARK: - UI Sections

    @ViewBuilder
    private var previewSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Preview")
                .font(.headline)

            if let img = sampleUIImage {
                Image(uiImage: img)
                    .resizable()
                    .scaledToFit()
                    .frame(maxWidth: .infinity)
                    .clipShape(RoundedRectangle(cornerRadius: 16))
            } else {
                ContentUnavailableView(
                    "No image",
                    systemImage: "photo",
                    description: Text("Thêm ảnh vào Assets.xcassets và đặt tên là \"sample\".")
                )
            }
        }
    }

    @ViewBuilder
    private var resultSection: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text("Result")
                .font(.headline)

            if vm.isLoading {
                Text("Waiting for server…")
                    .foregroundStyle(.secondary)
            } else if let card = vm.Card {
                CardResultView(card: card)
            } else {
                Text("No result yet.")
                    .foregroundStyle(.secondary)
            }
        }
        .padding(.top, 6)
    }

    private var loadingOverlay: some View {
        ZStack {
//            Color.black.opacity(0.55)
//                .ignoresSafeArea()

            VStack(spacing: 12) {
                ProgressView()
                Text("Detecting… \(elapsed)s")
                    .font(.system(size: 15, weight: .semibold))
                    .foregroundStyle(.white)

                Text("API của bạn trả về chậm, vui lòng chờ.")
                    .font(.system(size: 13))
                    .foregroundStyle(.white.opacity(0.85))

                Button {
                    cancelDetect()
                } label: {
                    Text("Cancel")
                        .frame(maxWidth: .infinity)
                }
                .buttonStyle(.bordered)
                .tint(.white)
                .padding(.top, 6)
                .frame(maxWidth: 200)
            }
            .padding()
            .background(.ultraThinMaterial)
            .clipShape(RoundedRectangle(cornerRadius: 16))
            .padding(.horizontal, 24)
        }
    }
}

// MARK: - Result View

private struct CardResultView: View {
    let card: Card

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title)
                .font(.system(size: 16, weight: .semibold))

            Text(String(describing: card))
                .font(.system(size: 13))
                .foregroundStyle(.secondary)
                .textSelection(.enabled)
        }
        .padding()
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.thinMaterial)
        .clipShape(RoundedRectangle(cornerRadius: 14))
    }

    private var title: String {
        if let v = mirrorValue("name") as? String, !v.isEmpty { return v }
        if let v = mirrorValue("title") as? String, !v.isEmpty { return v }
        return "Detected Card"
    }

    private func mirrorValue(_ key: String) -> Any? {
        let m = Mirror(reflecting: card)
        for child in m.children where child.label == key {
            return child.value
        }
        return nil
    }
}

#Preview {
    ContentView()
}
