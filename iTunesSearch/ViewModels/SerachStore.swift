import Foundation
import Observation

@Observable
class SearchStore {
    
    private(set) var state = APIState.idle
    private(set) var lastSearch = ""
    
    let mediaType: MediaType
    
    init(mediaType: MediaType) {
        self.mediaType = mediaType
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
                state = tracks.isEmpty ? .empty : .loaded(tracks)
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
}


