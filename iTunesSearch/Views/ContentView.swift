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
            Tab("Favorites", systemImage: "heart.fill"){
                FavoritesView()
            }
        }
    }
}

#Preview {
    ContentView()
        .environment(SongStore())
        .environment(MusicVideoStore())
        .environment(FavoritesStore())
}
