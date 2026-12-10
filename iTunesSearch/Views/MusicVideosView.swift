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
                idleMessage: "Start typing to search for music videos",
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
                prompt: "Artist or music video"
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

