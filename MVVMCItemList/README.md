# MVVMC Item List

A Swift iOS application that demonstrates the MVVMC (Model-View-ViewModel-Coordinator) architecture pattern. The app downloads a list of items with images and allows users to tap on items to view full-size images in a detail view.

## Features

- **MVVMC Architecture**: Clean separation of concerns using Model-View-ViewModel-Coordinator pattern
- **Image Downloading**: Downloads and caches images from URLs
- **List View**: Displays items in a table view with thumbnails
- **Detail View**: Shows full-size images with item details
- **Pull to Refresh**: Refresh the item list by pulling down
- **Error Handling**: Proper error handling with user-friendly alerts
- **Image Caching**: Efficient image caching to improve performance

## Project Structure

```
MVVMCItemList/
├── App/
│   ├── AppDelegate.swift
│   └── SceneDelegate.swift
├── Models/
│   └── Item.swift
├── Views/
│   ├── ItemListViewController.swift
│   └── ItemDetailViewController.swift
├── ViewModels/
│   ├── ItemListViewModel.swift
│   └── ItemDetailViewModel.swift
├── Services/
│   └── NetworkService.swift
├── Coordinators/
│   └── AppCoordinator.swift
└── Resources/
    ├── Info.plist
    ├── Main.storyboard
    ├── LaunchScreen.storyboard
    └── Assets.xcassets/
```

## Architecture Components

### Model
- **Item.swift**: Data model representing items with properties like id, title, description, and image URLs

### View
- **ItemListViewController**: Displays the list of items in a table view
- **ItemDetailViewController**: Shows the full image and details of a selected item

### ViewModel
- **ItemListViewModel**: Manages the list data, handles API calls, and provides data to the list view
- **ItemDetailViewModel**: Manages the detail view data and image loading

### Coordinator
- **AppCoordinator**: Main coordinator that manages navigation flow
- **ItemListCoordinator**: Handles navigation from list to detail view
- **ItemDetailCoordinator**: Manages the detail view presentation

### Services
- **NetworkService**: Handles API calls and image downloading
- **ImageCache**: Provides image caching functionality

## How It Works

1. **App Launch**: The `AppDelegate` creates an `AppCoordinator` which sets up the initial navigation
2. **List Loading**: The `ItemListViewController` uses `ItemListViewModel` to fetch items from the network service
3. **Image Loading**: Thumbnails are loaded asynchronously and cached for better performance
4. **Navigation**: When a user taps an item, the coordinator handles navigation to the detail view
5. **Detail View**: The `ItemDetailViewController` displays the full image and item details

## Sample Data

The app uses sample data from [Picsum Photos](https://picsum.photos/) for demonstration purposes. In a real application, you would replace this with your actual API endpoints.

## Requirements

- iOS 17.0+
- Xcode 16.1+
- Swift 5.0+

## Installation

1. Clone the repository
2. Open `MVVMCItemList.xcodeproj` in Xcode 16.1
3. Select your target device or simulator
4. Build and run the project

## Usage

1. Launch the app to see the list of items
2. Pull down to refresh the list
3. Tap on any item to view its full image and details
4. Use the back button to return to the list

## Key Benefits of MVVMC

- **Separation of Concerns**: Each component has a specific responsibility
- **Testability**: ViewModels can be easily unit tested
- **Maintainability**: Clear structure makes the code easy to maintain
- **Scalability**: Easy to add new features and screens
- **Reusability**: Components can be reused across different parts of the app

## Customization

To customize the app for your needs:

1. **Replace Sample Data**: Update the `NetworkService.fetchItems()` method to use your actual API
2. **Modify Item Model**: Update the `Item` struct to match your data structure
3. **Add New Features**: Follow the MVVMC pattern to add new screens and functionality
4. **Styling**: Update the UI components in the ViewControllers to match your design

## License

This project is for educational purposes and can be freely used and modified. 