import Foundation

enum SortOption: String, CaseIterable, Identifiable {
    case relevance = "Relevancia"
    case releaseDate = "Fecha (más recientes)"
    case duration = "Duración (más cortos)"
    case price = "Precio (más baratos)"
    
    var id: Self { self }
}
