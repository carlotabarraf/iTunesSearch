import SwiftUI
import AVKit

struct MusicVideoDetailView: View {
    let video: Track
    
    @Environment(\.verticalSizeClass) private var verticalSizeClass
    
    @State private var player: AVPlayer?
    
    var body: some View {
        let layout = verticalSizeClass == .compact
            ? AnyLayout(HStackLayout(alignment: .top, spacing: 24))
            : AnyLayout(VStackLayout(spacing: 20))
        
        ScrollView {
            layout {
                ArtworkView(url: video.largeArtworkURL)
                
                VStack(spacing: 20) {
                    TrackHeaderView(track: video)
                    videoSection
                }
            }
            .padding()
        }
        .navigationTitle(video.trackName)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar{
            ToolbarItem(placement: .topBarTrailing) {
                FavoriteButton(track: video, type: .musicVideo)
            }
        }
        .onAppear {
            if player == nil, let url = video.previewURL {
                player = AVPlayer(url: url)
            }
        }
        .onDisappear {
            player?.pause()
        }
    }
    
    private var videoSection: some View {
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
}
