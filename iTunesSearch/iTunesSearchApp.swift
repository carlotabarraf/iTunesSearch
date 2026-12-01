import SwiftUI

@main
struct iTunesSearchApp: App {
    
    @State private var songStore = SongStore()
    @State private var musicVideoStore = MusicVideoStore()
    @State private var favoritesStore = FavoritesStore()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(songStore)
                .environment(musicVideoStore)
                .environment(favoritesStore)
        }
    }
}
