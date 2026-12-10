import Foundation

struct APIService {
    
    static let baseURL = "https://itunes.apple.com/search"
    
    static func searchTracks(term: String, type: MediaType) async throws -> [Track] {
        
        var components = URLComponents(string: baseURL)
        components?.queryItems = [
            URLQueryItem(name: "term", value: term),
            URLQueryItem(name: "media", value: type.media),
            URLQueryItem(name: "entity", value: type.entity)
        ]
        guard let url = components?.url else {
            throw APIError.invalidURL
        }
        print("Request to:", url)
        
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            
            guard let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else {
                throw APIError.invalidResponse
            }
            
            let searchResponse = try JSONDecoder().decode(SearchResponse.self, from: data)
            return searchResponse.results
            
        } catch let error as APIError {
            throw error
        } catch let error as DecodingError {
            print("Decoding error:", error)
            throw APIError.decoding(error)
        } catch {
            print("Network error:", error)
            throw APIError.networkError(error)
        }
    }
}

