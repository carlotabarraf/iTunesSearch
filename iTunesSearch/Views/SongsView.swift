import SwiftUI

struct SongsView: View {
    var body: some View {
        NavigationStack {
            Text("Songs")
                .navigationTitle("Songs")
        }
    }
}

#Preview {
    SongsView()
}
