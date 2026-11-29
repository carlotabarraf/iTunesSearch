import Foundation

struct SearchResponse: Codable {
    let resultCount: Int
    let results: [Track]
}
