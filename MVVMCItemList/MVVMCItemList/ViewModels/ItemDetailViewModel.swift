import Foundation
import UIKit

protocol ItemDetailViewModelDelegate: AnyObject {
    func didUpdateImage()
    func didStartLoadingImage()
    func didFinishLoadingImage()
    func didEncounterError(_ error: Error)
}

class ItemDetailViewModel {
    weak var delegate: ItemDetailViewModelDelegate?
    
    private let networkService = NetworkService.shared
    private(set) var item: Item
    private(set) var fullImage: UIImage?
    private(set) var isLoadingImage = false
    
    init(item: Item) {
        self.item = item
    }
    
    var title: String {
        return item.title
    }
    
    var description: String {
        return item.description
    }
    
    var imageURL: String {
        return item.imageURL
    }
    
    // MARK: - Image Loading
    
    func loadFullImage() {
        isLoadingImage = true
        delegate?.didStartLoadingImage()
        
        networkService.downloadImageWithCache(from: item.imageURL) { [weak self] image in
            DispatchQueue.main.async {
                self?.isLoadingImage = false
                self?.delegate?.didFinishLoadingImage()
                
                if let image = image {
                    self?.fullImage = image
                    self?.delegate?.didUpdateImage()
                } else {
                    let error = NSError(domain: "ImageError", code: 1, userInfo: [NSLocalizedDescriptionKey: "Failed to load image"])
                    self?.delegate?.didEncounterError(error)
                }
            }
        }
    }
} 