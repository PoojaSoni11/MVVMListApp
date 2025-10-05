import Foundation

struct Item: Codable {
    let id: Int
    let title: String
    let description: String
    let imageURL: String
    let thumbnailURL: String
    
    enum CodingKeys: String, CodingKey {
        case id
        case title
        case description
        case imageURL = "image_url"
        case thumbnailURL = "thumbnail_url"
    }
}

// Sample data for testing
extension Item {
    static let sampleItems: [Item] = [
        Item(id: 1, title: "Beautiful Landscape", description: "A stunning landscape with mountains and lakes", imageURL: "https://picsum.photos/800/600", thumbnailURL: "https://picsum.photos/200/150"),
        Item(id: 2, title: "City Skyline", description: "Modern city skyline at sunset", imageURL: "https://picsum.photos/800/600?random=1", thumbnailURL: "https://picsum.photos/200/150?random=1"),
        Item(id: 3, title: "Nature Photography", description: "Close-up of flowers in bloom", imageURL: "https://picsum.photos/800/600?random=2", thumbnailURL: "https://picsum.photos/200/150?random=2"),
        Item(id: 4, title: "Ocean Waves", description: "Peaceful ocean waves crashing on the shore", imageURL: "https://picsum.photos/800/600?random=3", thumbnailURL: "https://picsum.photos/200/150?random=3"),
        Item(id: 5, title: "Forest Path", description: "Mysterious forest path through the trees", imageURL: "https://picsum.photos/800/600?random=4", thumbnailURL: "https://picsum.photos/200/150?random=4"),
        Item(id: 6, title: "Desert Sunset", description: "Breathtaking desert sunset with sand dunes", imageURL: "https://picsum.photos/800/600?random=5", thumbnailURL: "https://picsum.photos/200/150?random=5"),
        Item(id: 7, title: "Mountain Peak", description: "Snow-capped mountain peak reaching the clouds", imageURL: "https://picsum.photos/800/600?random=6", thumbnailURL: "https://picsum.photos/200/150?random=6"),
        Item(id: 8, title: "Waterfall", description: "Majestic waterfall cascading down rocks", imageURL: "https://picsum.photos/800/600?random=7", thumbnailURL: "https://picsum.photos/200/150?random=7")
    ]
} 