import SwiftUI

struct MusicVideosView: View {
    
    @Environment(MusicVideoStore.self) private var musicVideoStore
    @State private var searchText = ""
    @State private var isSearchPresented = false
    
    var body: some View {
        NavigationStack {
            SearchResultsView(
                state: musicVideoStore.state,
                lastSearch: musicVideoStore.lastSearch,
                idleMessage: "Empieza a escribir para buscar videoclips",
                subtitle: { video in video.formattedDuration },
                destination: { video in MusicVideoDetailView(video: video) },
                onRetry: { musicVideoStore.intentRetry() }
            )
            .navigationTitle("Music Videos")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    SortMenu(store: musicVideoStore)
                }
            }
            .searchable(
                text: $searchText,
                isPresented: $isSearchPresented,
                placement: .navigationBarDrawer(displayMode: .always),
                prompt: "Artista o videoclip"
            )
            .onSubmit(of: .search) {
                musicVideoStore.intentSearch(searchText)
                isSearchPresented = false
            }
            .onChange(of: searchText) { _, newValue in
                if newValue.isEmpty {
                    musicVideoStore.intentClear()
                }
            }
        }
    }
}

#Preview {
    MusicVideosView()
        .environment(MusicVideoStore())
}

