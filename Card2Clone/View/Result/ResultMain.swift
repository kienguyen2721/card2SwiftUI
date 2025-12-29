//
//  ResultMain.swift
//  Card2Clone
//
//  Created by Nguyễn Trung Kiên on 29/12/25.
//

import Foundation
import SwiftUI

struct ResultMain: View {
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView(showsIndicators: false) {
                VStack(spacing: 20) {
                    Header()
                    CardImage()
                    CardTitle()
                    PriceScore()
                    InfoDescription()
                    Wiki()
                    EbaySection()
                }
                .padding(.horizontal, 16)
                .padding(.bottom, 110) // chừa chỗ bottom bar
            }

            BottomBar()
        }
    }
}

// MARK: - Local Subviews (only used in this screen)
private extension ResultMain {

    struct Header: View {
        var body: some View {
            HStack {
                Button {} label: {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 18, weight: .semibold))
                }

                Spacer()

                Text("Result")
                    .font(.headline)

                Spacer()

                // giữ layout cân giữa (giống iOS)
                Color.clear.frame(width: 32, height: 32)
            }
            .foregroundColor(.white)
            .padding(.top, 10)
        }
    }

    struct CardImage: View {
        var body: some View {

            HStack {
                Spacer()
                Image("nibiru")
                    .resizable()
                    .scaledToFill()
                    .frame(
//                        minWidth: 0,
//                        maxWidth: .infinity,
                        minHeight: 378,
                        maxHeight: 378
                    )

                    .clipped()
                Spacer()
            }
            

        }
    }

    struct CardTitle: View {
        var body: some View {
            Text("Secret Lair x Hatsune Miku:\nWinter Diva EN")
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundColor(.white)
                .multilineTextAlignment(.center)
        }
    }

    struct PriceScore: View {
        var body: some View {
            HStack(spacing: 12) {
                CapsuleCard {
                    HStack(spacing: 10) {
                        Circle()
                            .fill(Color.yellow.opacity(0.9))
                            .frame(width: 34, height: 34)
                            .overlay(Text("$").fontWeight(.bold).foregroundColor(.black))

                        VStack(alignment: .leading, spacing: 4) {
                            Text("Reference Price")
                                .font(.caption)
                                .foregroundColor(.white.opacity(0.7))
                            Text("$29.99 - $2678968")
                                .font(.subheadline)
                                .fontWeight(.bold)
                                .foregroundColor(.white)
                        }

                        Spacer()
                    }
                }
                .frame(height: 60)

                CapsuleCard {
                    HStack(spacing: 8) {
                        RoundedRectangle(cornerRadius: 6)
                            .fill(Color.red.opacity(0.9))
                            .frame(width: 26, height: 26)
                            .overlay(Text("✦").foregroundColor(.white))

                        Text("Card Score")
                            .font(.caption)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)

                        Spacer(minLength: 0)
                    }
                }
                .frame(width: 110, height: 60)
            }
        }
    }

    struct InfoDescription: View {
        var body: some View {
            VStack(alignment: .leading, spacing: 12) {
                Text("Infor & Description")
                    .font(.headline)
                    .foregroundColor(.white)

                VStack(spacing: 12) {
                    InfoRow(title: "Number", value: "116")
                    InfoRow(title: "Name", value: "Gardevoir-EX")
                    InfoRow(title: "Rarity", value: "Rare Secret")
                    InfoRow(title: "Year", value: "2016")
                    InfoRow(title: "Set", value: "Steam Siege")
                    InfoRow(title: "Series", value: "XY")
                    InfoRow(title: "Valuation", value: "$18,05-$123.31")
                    InfoRow(title: "Certified Population", value: "1.014")
                }
                .padding(14)
                .frame(maxWidth: .infinity, alignment: .leading)
                .background(Color.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 16))
            }
        }
    }

    struct InfoRow: View {
        let title: String
        let value: String

        var body: some View {
            HStack {
                Text(title).foregroundColor(.white.opacity(0.6))
                Spacer()
                Text(value).foregroundColor(.white)
            }
            .font(.subheadline)
        }
    }


    struct Wiki: View {
        var body: some View {
            VStack(alignment: .leading, spacing: 10) {
                Text("Wiki")
                    .font(.headline)
                    .foregroundColor(.white)

                CapsuleCard {
                    HStack {
                        Circle()
                            .fill(Color.white.opacity(0.12))
                            .frame(width: 28, height: 28)
                            .overlay(Text("W").foregroundColor(.white).fontWeight(.bold))

                        Text("Wikipedia")
                            .foregroundColor(.white)
                            .fontWeight(.semibold)

                        Spacer()

                        Image(systemName: "chevron.right")
                            .foregroundColor(.white.opacity(0.7))
                    }
                }
                .frame(height: 54)
            }
        }
    }

    struct EbaySection: View {
        var body: some View {
            VStack(alignment: .leading, spacing: 12) {
                Text("Ebay")
                    .font(.headline)
                    .foregroundColor(.white)

                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 12) {
                        ForEach(0..<3) { _ in
                            EbayItem()
                        }
                    }
                }
            }
        }
    }

    struct EbayItem: View {
        var body: some View {
            RoundedRectangle(cornerRadius: 18)
                .fill(Color.white.opacity(0.08))
                .frame(width: 165, height: 230)
                .overlay(
                    VStack(alignment: .leading, spacing: 10) {
                        RoundedRectangle(cornerRadius: 12)
                            .fill(Color.gray.opacity(0.25))
                            .frame(height: 120)
                            .overlay(
                                Text("THUMB")
                                    .foregroundColor(.white.opacity(0.6))
                                    .font(.caption)
                            )

                        Text("Name Card")
                            .foregroundColor(.white)
                            .fontWeight(.semibold)

                        Text("Price: $123.68")
                            .foregroundColor(.white.opacity(0.7))
                            .font(.subheadline)

                        Spacer()
                    }
                    .padding(10)
                )

            // Thay thumb ảnh thật:
            // Image("thumb_name")
            //   .resizable().scaledToFill()
            //   .frame(height: 120)
            //   .clipped()
        }
    }

    struct BottomBar: View {
        var body: some View {
            VStack {
                Spacer()

                HStack(spacing: 12) {
                    Button {} label: {
                        Image(systemName: "camera")
                            .font(.system(size: 18, weight: .semibold))
                            .foregroundColor(.white)
                            .frame(width: 44, height: 44)
                            .background(Color.white.opacity(0.15))
                            .clipShape(Circle())
                    }

                    Button {} label: {
                        Text("+ Add to Deck")
                            .font(.headline)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity, minHeight: 46)
                            .background(Color.pink)
                            .clipShape(Capsule())
                    }
                }
                .padding(.horizontal, 16)
                .padding(.top, 12)
                .padding(.bottom, 16)
                .background(Color.black.opacity(0.92))
            }
        }
    }

    struct CapsuleCard<Content: View>: View {
        @ViewBuilder var content: Content

        var body: some View {
            RoundedRectangle(cornerRadius: 16)
                .fill(Color.white.opacity(0.08))
                .overlay(content.padding(.horizontal, 14))
        }
    }
}

#Preview {
    ResultMain()
}
