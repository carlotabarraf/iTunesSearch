import SwiftUI

struct FavoriteButton: View {
    @Environment(FavoritesStore.self) private var favoritesStore
    let track: Track
    let type: MediaType
    var body: some View {
        let isFavorite = favoritesStore.isFavorite(track)
        
        Button{
            favoritesStore.intentToggleFavorite(track, type: type)
        } label: {
            Image(systemName: isFavorite ? "heart.fill" : "heart")
        }
        .accessibilityLabel(isFavorite ? "Remove from favorites" : "Add to favorites")
    }
}
