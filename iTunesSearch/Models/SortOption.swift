import Foundation

enum SortOption: String, CaseIterable, Identifiable {
    case relevance = "Relevance"
    case releaseDate = "Date (newest first)"
    case duration = "Duration (shortest first)"
    case price = "Price (lowest first)"
    
    var id: Self { self }
}
