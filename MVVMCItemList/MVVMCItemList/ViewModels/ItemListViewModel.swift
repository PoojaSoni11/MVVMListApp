import Foundation
import UIKit

protocol ItemListViewModelDelegate: AnyObject {
    func didUpdateItems()
    func didStartLoading()
    func didFinishLoading()
    func didEncounterError(_ error: Error)
}

class ItemListViewModel {
    weak var delegate: ItemListViewModelDelegate?
    
    private let networkService = NetworkService.shared
    private(set) var items: [Item] = []
    private(set) var isLoading = false
    
    var numberOfItems: Int {
        return items.count
    }
    
    func item(at index: Int) -> Item? {
        guard index >= 0 && index < items.count else { return nil }
        return items[index]
    }
    
    // MARK: - Data Loading
    
    func loadItems() {
        isLoading = true
        delegate?.didStartLoading()
        
        networkService.fetchItems { [weak self] result in
            DispatchQueue.main.async {
                self?.isLoading = false
                self?.delegate?.didFinishLoading()
                
                switch result {
                case .success(let items):
                    self?.items = items
                    self?.delegate?.didUpdateItems()
                case .failure(let error):
                    self?.delegate?.didEncounterError(error)
                }
            }
        }
    }
    
    // MARK: - Image Loading
    
    func loadThumbnail(for item: Item, completion: @escaping (UIImage?) -> Void) {
        networkService.downloadImageWithCache(from: item.thumbnailURL, completion: completion)
    }
    
    // MARK: - Item Selection
    
    func selectItem(at index: Int) -> Item? {
        return item(at: index)
    }
} 