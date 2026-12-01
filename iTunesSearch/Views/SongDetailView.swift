import SwiftUI

struct SongDetailView: View {
    let song: Track
    
    @Environment(\.verticalSizeClass) private var verticalSizeClass
    
    var body: some View {
        let layout = verticalSizeClass == .compact
            ? AnyLayout(HStackLayout(alignment: .top, spacing: 24))
            : AnyLayout(VStackLayout(spacing: 20))
        
        ScrollView {
            layout {
                ArtworkView(url: song.largeArtworkURL)
                
                VStack(spacing: 20) {
                    TrackHeaderView(track: song)
                    songInfo
                }
            }
            .padding()
        }
        .navigationTitle(song.trackName)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar{
            ToolbarItem(placement: .topBarTrailing) {
                FavoriteButton(track: song, type: .song)
            }
        }
    }
    
    private var songInfo: some View {
        VStack(spacing: 12) {
            LabeledContent("Álbum", value: song.albumText)
            Divider()
            LabeledContent("Duración", value: song.formattedDuration)
            Divider()
            LabeledContent("Precio", value: song.formattedPrice)
        }
        .padding()
        .background(Color("CardBackground"))
        .clipShape(RoundedRectangle(cornerRadius: 12))
    }
}

