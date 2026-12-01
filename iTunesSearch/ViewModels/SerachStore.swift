import Foundation
import Observation

@Observable
class SearchStore {
    
    private(set) var state = APIState.idle
    private(set) var lastSearch = ""
    private(set) var sortOption = SortOption.relevance
    
    private var originalTracks: [Track] = []
    
    let mediaType: MediaType
    
    init(mediaType: MediaType) {
        self.mediaType = mediaType
    }
    
    var hasResults: Bool {
        if case .loaded = state {
            return true
        }
        return false
    }
    
    func intentSearch(_ text: String) {
        let term = text.trimmingCharacters(in: .whitespacesAndNewlines)
        
        guard term.isEmpty == false else {
            state = .idle
            return
        }
        
        lastSearch = term
        state = .loading
        
        Task {
            do {
                let tracks = try await APIService.searchTracks(term: term, type: mediaType)
                originalTracks = tracks
                state = tracks.isEmpty ? .empty : .loaded(sorted(tracks))
            } catch {
                state = .error(error.localizedDescription)
            }
        }
    }
    
    func intentRetry() {
        intentSearch(lastSearch)
    }
    
    func intentClear() {
        state = .idle
    }
    
    func intentSort(by option: SortOption) {
        sortOption = option
        if hasResults {
            state = .loaded(sorted(originalTracks))
        }
    }
    
    private func sorted(_ tracks: [Track]) -> [Track] {
        switch sortOption {
        case .relevance:
            return tracks
        case .releaseDate:
            return tracks.sorted { ($0.releaseDateValue ?? .distantPast)>($1.releaseDateValue ?? .distantPast) }
        case .duration:
            return tracks.sorted { ($0.trackTimeMillis ?? 0)<($1.trackTimeMillis ?? 0) }
        case .price:
            return tracks.sorted { ($0.trackPrice ?? .infinity)<($1.trackPrice ?? .infinity) }
        }
    }
}
