import Foundation

struct Track: Codable, Identifiable, Hashable {
    
    let trackId: Int
    let trackName: String
    let artistName: String
    
    let collectionName: String?
    let artworkUrl100: String?
    let releaseDate: String?
    let primaryGenreName: String?
    let tracktimeMillis: Int?
    let trackPrice: Int?
    let currency: String?
    let previewUrl: String?
    
    var id: Int { trackId }
    
}

extension Track {
    
    var artworkUrl: URL? {
        guard let artworkUrl100 else { return nil }
        return URL(string: artworkUrl100)
    }
    
    var largestArtworkUrl: URL? {
        guard let artworkUrl100 else { return nil }
        return URL(string: artworkUrl100.replacingOccurrences(of: "100x100", with: "600x600"))
    }
    
    var previewURL: URL? {
        guard let previewUrl else { return nil }
        return URL(string: previewUrl)
    }
    
    var releaseDateValue: Date? {
        guard let releaseDate else { return nil }
        return ISO8601DateFormatter().date(from: releaseDate)
    }
    
    var formattedReleaseDate: String{
        guard let date = releaseDateValue else { return "Fecha no disponible" }
        return date.formatted(.iso8601.year().month().day())
    }
    
    var formattedDuration: String {
        guard let tracktimeMillis else { return "--:--" }
        let totalSeconds = tracktimeMillis / 1000
        let minutes = totalSeconds / 60
        let seconds = totalSeconds % 60
        return String(format: "%02d:%02d", minutes, seconds)
    }
    
    var formattedPrice: String? {
        guard let trackPrice, let currency else {return "Precio no disponible"}
        return trackPrice.formatted(.currency(code: currency))
    }
    
    var albumText: String {
        collectionName ?? "Album desconocido"
    }
    
    var genreText: String {
        primaryGenreName ?? "Género desconocido"
    }
}
