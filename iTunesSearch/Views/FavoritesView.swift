import SwiftUI

struct FavoritesView: View {
    @Environment(FavoritesStore.self) private var favoritesStore
    
    var body: some View {
        NavigationStack {
            Group {
                if favoritesStore.songs.isEmpty && favoritesStore.musicVideos.isEmpty {
                    ContentUnavailableView(
                        "Sin favoritos todavía",
                        systemImage: "heart",
                        description: Text("Pulsa el corazón en el detalle de una canción o un videoclip para guardarlo aquí")
                    )
                } else {
                    List {
                        if favoritesStore.songs.isEmpty == false {
                            Section("Songs") {
                                ForEach(favoritesStore.songs) { song in
                                    NavigationLink(destination: SongDetailView(song: song)) {
                                        TrackRowView(track: song, subtitle: song.albumText)
                                    }
                                }
                                .onDelete { offsets in
                                    favoritesStore.intentRemove(at: offsets, type: .song)
                                }
                            }
                        }
                        
                        if favoritesStore.musicVideos.isEmpty == false {
                            Section("Music Videos") {
                                ForEach(favoritesStore.musicVideos) { video in
                                    NavigationLink(destination: MusicVideoDetailView(video: video)) {
                                        TrackRowView(track: video, subtitle: video.formattedDuration)
                                    }
                                }
                                .onDelete { offsets in
                                    favoritesStore.intentRemove(at: offsets, type: .musicVideo)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Favoritos")
        }
    }
}


