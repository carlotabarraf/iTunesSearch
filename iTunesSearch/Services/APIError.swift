import Foundation

enum APIError: Error {
    case invalidURL
    case invalidResponse
    case decoding(Error)
    case network(Error)
    
    var errorDescription: String? {
        switch self {
        case .invalidURL: return "Invalid URL"
        case .invalidResponse: return "Invalid response"
        case .decoding(let error): return "Decoding error: \(error.localizedDescription)"
        case .network(let error): return "Network error: \(error.localizedDescription)"
        }
    }
}
