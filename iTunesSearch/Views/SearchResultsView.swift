import SwiftUI

struct SearchResultsView<Destination: View>: View {
    let state: APIState
    let lastSearch: String
    let idleMessage: String
    let subtitle: (Track) -> String
    let destination: (Track) -> Destination
    let onRetry: () -> Void
    
    var body: some View {
        switch state {
        case .idle:
            IdleStateView(message: idleMessage)
        case .loading:
            LoadingStateView()
        case .loaded(let tracks):
             List {
                 Section {
                     ForEach(tracks) { track in
                         NavigationLink(destination: destination(track)) {
                             TrackRowView(track: track, subtitle: subtitle(track))
                         }
                     }
                 } header: {
                     Text("Results for \"\(lastSearch)\"")
                 }
             }
             .listStyle(.plain)
        case .empty:
            EmptyStateView(searchTerm: lastSearch)
        case .error(let message):
            ErrorStateView(message: message, retryAction: onRetry)
        }
    }
}


