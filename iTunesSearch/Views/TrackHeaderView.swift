import SwiftUI

struct TrackHeaderView: View {
    let track: Track
    
    var body: some View {
        VStack(spacing: 6) {
            Text(track.trackName)
                .font(.title2)
                .bold()
                .multilineTextAlignment(.center)
            Text(track.artistName)
                .font(.headline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)
            HStack(spacing: 16) {
                Label(track.genreText, systemImage: "guitars")
                Label(track.formattedReleaseDate, systemImage: "calendar")
            }
            .font(.subheadline)
            .foregroundStyle(Color("SecondaryAccent"))
        }
    }
}
