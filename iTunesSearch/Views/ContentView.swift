import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            Tab("Songs", systemImage: "music.note"){
                SongsView()
            }
            Tab("Music Videos", systemImage: "music.note.tv"){
                MusicVideosView()
            }
        }
    }
}

#Preview {
    ContentView()
        .environment(SongStore())
        .environment(MusicVideoStore())
}
