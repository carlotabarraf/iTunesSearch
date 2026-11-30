import SwiftUI
import AVKit

struct MusicVideoDetailView: View {
    let video: Track
    
    @State private var player: AVPlayer?
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                ArtworkView(url: video.largeArtworkURL)
                
                TrackHeaderView(track: video)
                
                VStack(alignment: .leading, spacing: 8) {
                    Text("Vista previa")
                        .font(.headline)
                    
                    if let player {
                        VideoPlayer(player: player)
                            .aspectRatio(16/9, contentMode: .fit)
                            .clipShape(RoundedRectangle(cornerRadius: 12))
                    } else {
                        ContentUnavailableView(
                            "Vídeo no disponible",
                            systemImage: "video.slash",
                            description: Text("Este videoclip no tiene vista previa")
                        )
                    }
                }
            }
            .padding()
        }
        .navigationTitle(video.trackName)
        .navigationBarTitleDisplayMode(.inline)
        .onAppear {
            try? AVAudioSession.sharedInstance().setCategory(.playback, mode: .moviePlayback)
            if player == nil, let url = video.previewURL {
                player = AVPlayer(url: url)
            }
        }
        .onDisappear {
            player?.pause()
        }
    }
}
