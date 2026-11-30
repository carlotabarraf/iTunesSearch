import SwiftUI

struct SongDetailView: View {
    let song: Track
    
    var body: some View {
        ScrollView {
            VStack(spacing: 20) {
                ArtworkView(url: song.largeArtworkURL)
                
                TrackHeaderView(track: song)
                
                VStack(spacing: 12) {
                    LabeledContent("Álbum", value: song.albumText)
                    Divider()
                    LabeledContent("Duración", value: song.formattedDuration)
                    Divider()
                    LabeledContent("Precio", value: song.formattedPrice)
                }
                .padding()
                .background(Color(.secondarySystemBackground))
                .clipShape(RoundedRectangle(cornerRadius: 12))
            }
            .padding()
        }
        .navigationTitle(song.trackName)
        .navigationBarTitleDisplayMode(.inline)
    }
}
