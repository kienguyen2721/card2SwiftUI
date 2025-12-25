//
//  DetectCardViewModel.swift
//  Card2Clone
//
//  Created by Nguyễn Trung Kiên on 25/12/25.
//
import Foundation
import SwiftUI
import Combine
import Moya
import SwiftData

@MainActor
final class LoadingViewModel: ObservableObject {
    @Published var data: Card?
    @Published var errorMessage: String?
    @Published var Card: Card?
    @Published var isShowError: Bool = false
    @Published var isSuccess: Bool = false
    @Published var isLoading: Bool = false
    
    let provider = DecryptHelper.shared.provider
    
    func identifyCard(capturedImage: UIImage?) async {
        isLoading = true
        defer { isLoading = false }
        
        do {
            
            guard let img = capturedImage else {
                throw NSError(domain: "capturedImage issues", code: 999)
            }
            
            
            let response = try await provider.asyncRequest(.identifyCard(image: img))
            
            
            guard let encryptedString: String = try response.mapJSON() as? String else {
                throw NSError(domain: "encryptedString issues", code: 999)
            }
            
            let apiResponse = try encryptedString.decryptToModel(API_KEY, as: ApiResponse.self)

            let resultData = apiResponse.data
            
            Card = resultData.first
            
            isSuccess = true
        } catch {
            print("Error fetch: \(error)")
            errorMessage = "Please try again"
            isShowError = true
        }
    }
    
//    func saveCard(context: ModelContext, card: RCardModel) {
//          context.insert(card)
//          try? context.save()
//      }
    
}

extension String {
    
    func decryptToModel<T: Decodable>(_ key: String, as type: T.Type) throws -> T {
        let decryptedData = try self.decrypt(key)
        decryptedData.printJSON()
        
        return try JSONDecoder().decode(T.self, from: decryptedData)
    }
}
