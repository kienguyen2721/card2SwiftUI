
import UIKit
import Moya
import Network
internal import Alamofire


enum CardAPIHelper {
    
    case identifyCard(image: UIImage)
}


extension CardAPIHelper: TargetType {
    
    var baseURL: URL { URL(string: API_BASE_URL)! }
    
    var path: String {
        switch self {
        case .identifyCard:
            return API_ENPOINT
        }
    }
    
    var method: Moya.Method {
        switch self {
        case .identifyCard:
            return .post
        }
    }
    
    
    var task: Moya.Task {
        switch self {
        case .identifyCard(let image):
            var formData: [Moya.MultipartFormData] = []
            
            let resized = image.resized()!
            let imageName = UUID().uuidString + ".jpg"
            let mimeType = "image/jpg"
            
       
            
            if let imageData = resized.jpegData(compressionQuality: 0.8) {
                let imgData = MultipartFormData(
                    provider: .data(imageData),
                    name: "image",
                    fileName: imageName,
                    mimeType: mimeType
                )
                formData.append(imgData)
            }
            
            return .uploadMultipart(formData)
        }
    }
    
    
    var headers: [String : String]? {
        return ["Content-type": "application/json"]
    }
}

extension MoyaProvider {
    func asyncRequest(_ target: Target) async throws -> Response {
        try await withCheckedThrowingContinuation { continuation in
            self.request(target) { result in
                switch result {
                case .success(let response):
                    continuation.resume(returning: response)
                case .failure(let error):
                    continuation.resume(throwing: error)
                }
            }
        }
    }
}

extension UIImage {
    func cropped(to rect: CGRect, in viewSize: CGSize) -> UIImage? {
        let scale = self.size.width / viewSize.width
        let scaledRect = CGRect(
            x: rect.origin.x * scale,
            y: rect.origin.y * scale,
            width: rect.size.width * scale,
            height: rect.size.height * scale
        )
        guard let cgImage = self.cgImage?.cropping(to: scaledRect) else { return nil }
        return UIImage(cgImage: cgImage)
    }
    
    
    func fixedOrientation() -> UIImage {
        if imageOrientation == .up {
            return self
        }

        UIGraphicsBeginImageContextWithOptions(size, false, scale)
        draw(in: CGRect(origin: .zero, size: size))
        let normalizedImage = UIGraphicsGetImageFromCurrentImageContext()
        UIGraphicsEndImageContext()
        return normalizedImage ?? self
    }
    
    func resized(maxDimension: CGFloat = 512) -> UIImage? {
        let widthRatio = maxDimension / size.width
        let heightRatio = maxDimension / size.height
        let scale = min(widthRatio, heightRatio, 1) // Không upscale
        
        let newSize = CGSize(width: size.width * scale, height: size.height * scale)
        
        return UIGraphicsImageRenderer(size: newSize).image { _ in
            draw(in: CGRect(origin: .zero, size: newSize))
        }
    }
}
