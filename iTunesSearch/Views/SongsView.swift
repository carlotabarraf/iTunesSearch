import SwiftUI

struct SongsView: View {
    
    @Environment(SongStore.self) private var songStore
    @State private var searchText = ""
    @State private var isSearchPresented = false
    
    var body: some View {
        NavigationStack {
            SearchResultsView(
                state: songStore.state,
                lastSearch: songStore.lastSearch,
                idleMessage: "Start typing to search for songs",
                subtitle: { song in song.albumText },
                destination: { song in SongDetailView(song: song) },
                onRetry: { songStore.intentRetry() }
            )
            .navigationTitle("Songs")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    SortMenu(store: songStore)
                }
            }
            .searchable(
                text: $searchText,
                isPresented: $isSearchPresented,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Artist or song"
            )
            .onSubmit(of: .search) {
                songStore.intentSearch(searchText)
                isSearchPresented = false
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

