import Foundation
import UIKit

class NetworkService {
    static let shared = NetworkService()
    
    private init() {}
    
    // MARK: - API Methods
    
    func fetchItems(completion: @escaping (Result<[Item], Error>) -> Void) {
        // Simulate API call with sample data
        DispatchQueue.main.asyncAfter(deadline: .now() + 1.0) {
            completion(.success(Item.sampleItems))
        }
    }
    
    // MARK: - Image Download Methods
    
    func downloadImage(from urlString: String, completion: @escaping (UIImage?) -> Void) {
        guard let url = URL(string: urlString) else {
            completion(nil)
            return
        }
        
        URLSession.shared.dataTask(with: url) { data, response, error in
            DispatchQueue.main.async {
                if let data = data, let image = UIImage(data: data) {
                    completion(image)
                } else {
                    completion(nil)
                }
            }
        }.resume()
    }
    
    func downloadImageWithCache(from urlString: String, completion: @escaping (UIImage?) -> Void) {
        // Check cache first
        if let cachedImage = ImageCache.shared.getImage(for: urlString) {
            completion(cachedImage)
            return
        }
        
        // Download if not cached
        downloadImage(from: urlString) { image in
            if let image = image {
                ImageCache.shared.setImage(image, for: urlString)
            }
            completion(image)
        }
    }
}

// MARK: - Image Cache

class ImageCache {
    static let shared = ImageCache()
    
    private let cache = NSCache<NSString, UIImage>()
    
    private init() {
        cache.countLimit = 100
        cache.totalCostLimit = 1024 * 1024 * 100 // 100 MB
    }
    
    func getImage(for key: String) -> UIImage? {
        return cache.object(forKey: key as NSString)
    }
    
    func setImage(_ image: UIImage, for key: String) {
        cache.setObject(image, forKey: key as NSString)
    }
    
    func clearCache() {
        cache.removeAllObjects()
    }
} 