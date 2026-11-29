import Foundation

enum MediaType {
    
    case song
    case musicVideo
    
    var media: String {
        switch self {
        case .song:
            return "music"
        case .musicVideo:
            return "musicVideo"
        }
    }
    
    var entity: String {
        switch self {
        case .song:
            return "song"
        case .musicVideo:
            return "musicVideo"
        }
    }
}
