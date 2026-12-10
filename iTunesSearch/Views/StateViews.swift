import SwiftUI

// Estado inicial: todavía no se ha buscado nada
struct IdleStateView: View {
    let message: String
    
    var body: some View {
        ContentUnavailableView(
            "Search in iTunes",
            systemImage: "magnifyingglass",
            description: Text(message)
        )
    }
}

// Cargando: la petición está en curso
struct LoadingStateView: View {
    var body: some View {
        ProgressView("Searching...")
    }
}

// Sin resultados: la búsqueda no ha encontrado nada
struct EmptyStateView: View {
    let searchTerm: String
    
    var body: some View {
        ContentUnavailableView.search(text: searchTerm)
    }
}

// Error: mensaje descriptivo + botón para reintentar
struct ErrorStateView: View {
    let message: String
    let retryAction: () -> Void
    
    var body: some View {
        ContentUnavailableView {
            Label("Something went wrong", systemImage: "wifi.exclamationmark")
        } description: {
            Text(message)
        } actions: {
            Button("Retry", action: retryAction)
                .buttonStyle(.borderedProminent)
        }
    }
}

#Preview("Idle") {
    IdleStateView(message: "Start typing to search for songs")
}

#Preview("Error") {
    ErrorStateView(message: "Network error: The Internet connection appears to be offline.") { }
}

