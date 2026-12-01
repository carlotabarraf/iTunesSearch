
import SwiftUI
import Observation

@Observable
class FavoritesStore {
    
    private(set) var songs: [Track] = []
    private(set) var musicVideos: [Track] = []
    
    private let songsKey = "favoriteSongs"
    private let musicVideosKey = "favoriteMusicVideos"
    
    init() {
        songs = load(key: songsKey)
        musicVideos = load(key: musicVideosKey)
    }
    
    func isFavorite(_ track: Track) -> Bool {
        songs.contains(where: { $0.id == track.id }) || musicVideos.contains(where: { $0.id == track.id })
    }
    
    func intentToggleFavorite(_ track: Track, type: MediaType) {
        switch type {
        case .song:
            songs = toggled(track, in: songs)
            save(songs, key: songsKey)
        case .musicVideo:
            musicVideos = toggled(track, in: musicVideos)
            save(musicVideos, key: musicVideosKey)
        }
    }
    
    func intentRemove(at offsets: IndexSet, type: MediaType) {
        switch type {
        case .song:
            songs.remove(atOffsets: offsets)
            save(songs, key: songsKey)
        case .musicVideo:
            musicVideos.remove(atOffsets: offsets)
            save(musicVideos, key: musicVideosKey)
        }
    }
    
    private func toggled(_ track: Track, in list: [Track]) -> [Track] {
        var newList = list
        if let index = newList.firstIndex(where: { $0.id == track.id }) {
            newList.remove(at: index)
        } else {
            newList.append(track)
        }
        return newList
    }
    
    private func save(_ tracks: [Track], key: String) {
        if let data = try? JSONEncoder().encode(tracks) {
            UserDefaults.standard.set(data, forKey: key)
        }
    }
    
    private func load(key: String) -> [Track] {
        guard let data = UserDefaults.standard.data(forKey: key),
              let tracks = try? JSONDecoder().decode([Track].self, from: data) else {
            return []
        }
        return tracks
    }
}

