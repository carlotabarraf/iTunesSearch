import SwiftUI

struct SongsView: View {
    
    @Environment(SongStore.self) private var songStore
    @State private var searchText = ""
    
    var body: some View {
        NavigationStack {
            SearchResultsView(
                state: songStore.state,
                lastSearch: songStore.lastSearch,
                idleMessage: "Empieza a escribir para buscar canciones",
                subtitle: { song in song.albumText },
                destination: { song in SongDetailView(song: song) },
                onRetry: { songStore.intentRetry() }
            )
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

