import SwiftUI

// Estado inicial: todavía no se ha buscado nada
struct IdleStateView: View {
    let message: String
    
    var body: some View {
        ContentUnavailableView(
            "Busca en iTunes",
            systemImage: "magnifyingglass",
            description: Text(message)
        )
    }
}

// Cargando: la petición está en curso
struct LoadingStateView: View {
    var body: some View {
        ProgressView("Buscando...")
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
            Label("Algo ha fallado", systemImage: "wifi.exclamationmark")
        } description: {
            Text(message)
        } actions: {
            Button("Reintentar", action: retryAction)
                .buttonStyle(.borderedProminent)
        }
    }
}

#Preview("Idle") {
    IdleStateView(message: "Empieza a escribir para buscar canciones")
}

#Preview("Error") {
    ErrorStateView(message: "Network error: The Internet connection appears to be offline.") { }
}

