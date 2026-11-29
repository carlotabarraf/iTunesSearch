import SwiftUI

@main
struct iTunesSearchApp: App {
    
    @State private var songStore = SongStore()
    @State private var musicVideoStore = MusicVideoStore()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environment(songStore)
                .environment(musicVideoStore)
        }
    }
}
