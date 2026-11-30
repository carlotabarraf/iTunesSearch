import SwiftUI

struct SongsView: View {
    
    @Environment(SongStore.self) private var songStore
    @State private var searchText = ""
    
    var body: some View {
        NavigationStack {
            Group {
                switch songStore.state {
                case .idle:
                    IdleStateView(message: "Empieza a escribir para buscar canciones")
                case .loading:
                    LoadingStateView()
                case .loaded(let songs):
                    List(songs) { song in
                        NavigationLink(destination: SongDetailView(song: song)) {
                            TrackRowView(track: song, subtitle: song.albumText)
                        }
                    }
                    .listStyle(.plain)
                case .empty:
                    EmptyStateView(searchTerm: songStore.lastSearch)
                case .error(let message):
                    ErrorStateView(message: message) {
                        songStore.intentRetry()
                    }
                }
            }
            .navigationTitle("Songs")
            .searchable(
                text: $searchText,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Artista o canción"
            )
            .onSubmit(of: .search) {
                songStore.intentSearch(searchText)
            }
            .onChange(of: searchText) { _, newValue in
                if newValue.isEmpty {
                    songStore.intentClear()
                }
            }
        }
    }
}

#Preview {
    SongsView()
        .environment(SongStore())
}
