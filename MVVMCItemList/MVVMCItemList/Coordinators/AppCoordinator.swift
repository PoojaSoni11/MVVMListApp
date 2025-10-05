import UIKit

protocol Coordinator: AnyObject {
    var childCoordinators: [Coordinator] { get set }
    var navigationController: UINavigationController { get set }
    
    func start()
}

extension Coordinator {
    func store(coordinator: Coordinator) {
        childCoordinators.append(coordinator)
    }
    
    func free(coordinator: Coordinator) {
        childCoordinators = childCoordinators.filter { $0 !== coordinator }
    }
}

class AppCoordinator: Coordinator {
    var childCoordinators: [Coordinator] = []
    var navigationController: UINavigationController
    private let window: UIWindow
    
    init(window: UIWindow) {
        self.window = window
        self.navigationController = UINavigationController()
    }
    
    func start() {
        let itemListCoordinator = ItemListCoordinator(navigationController: navigationController)
        store(coordinator: itemListCoordinator)
        itemListCoordinator.start()
        
        window.rootViewController = navigationController
        window.makeKeyAndVisible()
    }
}

class ItemListCoordinator: Coordinator {
    var childCoordinators: [Coordinator] = []
    var navigationController: UINavigationController
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    func start() {
        let itemListViewController = ItemListViewController()
        itemListViewController.coordinator = self
        navigationController.pushViewController(itemListViewController, animated: false)
    }
    
    func showItemDetail(for item: Item) {
        let itemDetailCoordinator = ItemDetailCoordinator(navigationController: navigationController, item: item)
        store(coordinator: itemDetailCoordinator)
        itemDetailCoordinator.start()
    }
}

class ItemDetailCoordinator: Coordinator {
    var childCoordinators: [Coordinator] = []
    var navigationController: UINavigationController
    private let item: Item
    
    init(navigationController: UINavigationController, item: Item) {
        self.navigationController = navigationController
        self.item = item
    }
    
    func start() {
        let itemDetailViewController = ItemDetailViewController()
        itemDetailViewController.coordinator = self
        itemDetailViewController.configure(with: item)
        navigationController.pushViewController(itemDetailViewController, animated: true)
    }
} 