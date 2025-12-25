//
//  DNResponse.swift
//  cardid_2
//
//  Created by Nguyễn Trung Kiên on 17/2/25.
//


import Foundation
import Foundation


import Foundation

struct ApiResponse: Codable {
    let errorCode: Int
    let errorMessage: String
    let data: [Card]

    enum CodingKeys: String, CodingKey {
        case errorCode = "error_code"
        case errorMessage = "error_message"
        case data
    }
}

import Foundation
import CryptoSwift
import Moya

final class DecryptHelper {
    static let shared = DecryptHelper()
    let provider = MoyaProvider<CardAPIHelper>()
}

extension String {
    func decrypt(_ key: String) throws -> Data {
        let iv = self[0 ..< 16]
        let contentBase64 = substring(fromIndex: 16)
        let aes = try AES(key: key, iv: iv, padding: .pkcs7)
        guard let contentData = Data(base64Encoded: contentBase64) else {
            throw NSError(domain: "decrypt", code: 999)
        }
        let decryptedBytes = try aes.decrypt(contentData.convertToBytes)
        return Data(decryptedBytes)
    }
}

private extension String {
    var length: Int {
        return count
    }

    subscript(i: Int) -> String {
        return self[i ..< i + 1]
    }

    func substring(fromIndex: Int) -> String {
        return self[min(fromIndex, length) ..< length]
    }

    func substring(toIndex: Int) -> String {
        return self[0 ..< max(0, toIndex)]
    }

    subscript(r: Range<Int>) -> String {
        let range = Range(uncheckedBounds: (lower: max(0, min(length, r.lowerBound)),
                                            upper: min(length, max(0, r.upperBound))))
        let start = index(startIndex, offsetBy: range.lowerBound)
        let end = index(start, offsetBy: range.upperBound - range.lowerBound)
        return String(self[start ..< end])
    }
}

fileprivate extension Data {
    var convertToBytes: [UInt8] {
        Array(self)
    }

    func convertToHexString() -> String {
        convertToBytes.toHexString()
    }
}

extension Data {
    func printJSON(pretty: Bool = true) {
        do {
            let jsonObject = try JSONSerialization.jsonObject(with: self, options: [])
            let jsonData = try JSONSerialization.data(withJSONObject: jsonObject, options: pretty ? .prettyPrinted : [])
            if let jsonString = String(data: jsonData, encoding: .utf8) {
                print("printJSON:\n " + jsonString)
            } else {
                print("❌ Cannot convert JSON to string")
            }
        } catch {
            print("❌ Parse JSON error: \(error.localizedDescription)")
        }
    }
}
