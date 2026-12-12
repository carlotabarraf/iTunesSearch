<div align="center">

# 🎵 iTunesSearch

**Busca canciones y videoclips en iTunes, mira su detalle y guarda tus favoritos**

**Carlota Barra · Marc Lafuente**

![La Salle](https://img.shields.io/badge/Televisores_interactivos-La_Salle-E8578A?style=for-the-badge)
![SwiftUI](https://img.shields.io/badge/SwiftUI-iOS_26-7B5CF0?style=for-the-badge&logo=swift&logoColor=white)
![MVVM](https://img.shields.io/badge/Arquitectura-MVVM-231d33?style=for-the-badge)

🎬 [**Ver vídeo de demostración**](https://youtu.be/CoZ-zE3yxBY)

<img src="Screenshots/songs-results.png" width="200">  <img src="Screenshots/song-detail.png" width="200">  <img src="Screenshots/music-video-detail.png" width="200">

</div>

---

## ✨ Funcionalidades

|||
|-|-|
|🔍 **Búsqueda**|Canciones y videoclips en dos pestañas, con `.searchable`|
|⏳ **Estados**|Inicial, cargando, resultados, sin resultados y error con *Retry*|
|📄 **Detalle**|Carátula, artista, género, fecha, álbum, duración y precio|
|▶️ **Vídeo**|Vista previa del videoclip con `VideoPlayer`|
|🔄 **Horizontal**|El detalle pasa a dos columnas (`verticalSizeClass` + `AnyLayout`)|
|🌙 **Modo oscuro**|Automático con Color Sets (*Any* / *Dark*)|

---

## 🌟 Extras

📄 **[Ficha técnica de los extras (PDF)](iTunesSearch-Extras.pdf)**

<table>
<tr>
<td width="230"><img src="Screenshots/sort-menu.png" width="220"></td>
<td>

### 1️⃣ Ordenación de resultados

Un botón **Sort** en la barra superior abre un menú para ordenar la lista. El criterio activo lleva un ✓.

* **Relevance** · orden original de la API
* **Date** · más reciente primero
* **Duration** · más corto primero
* **Price** · más barato primero

**Cómo funciona:** el enum `SortOption` define los criterios; el menú llama a `intentSort(by:)` del Store, que reordena con `sorted(by:)` a partir de una copia de los resultados originales.

**Dónde está:** `SortOption` · `SearchStore` · `SortMenu` · `SongsView` · `MusicVideosView`

> 💡 La lógica vive en `SearchStore`, así las dos pestañas la heredan sin repetir código.

</td>
</tr>
<tr>
<td width="230"><img src="Screenshots/favorites.png" width="220"></td>
<td>

### 2️⃣ Favoritos persistentes

Un **corazón** en el detalle de cada canción o videoclip la guarda en favoritos (♡ → ♥).

* Nueva pestaña **Favorites** con secciones *Songs* y *Music Videos*
* Cada fila abre su detalle · **deslizar** para borrar
* Se **mantienen al cerrar** y volver a abrir la app

**Cómo funciona:** `FavoritesStore` se crea una vez en la App y se comparte con `.environment`. Cada cambio convierte la lista a JSON y la guarda en `UserDefaults`; al arrancar, se vuelve a cargar.

**Dónde está:** `FavoritesStore` · `iTunesSearchApp` · `FavoriteButton` · `FavoritesView` · `ContentView`

> 💡 `UserDefaults` + `Codable` en lugar de SwiftData: son pocos datos y `Track` ya era `Codable` por la API.

</td>
</tr>
</table>

---

## 📱 En horizontal

<div align="center">
<img src="Screenshots/music-video-landscape.png" width="420">&nbsp;&nbsp;<img src="Screenshots/music-videos-landscape.png" width="420">
</div>

---

## 🧱 Arquitectura MVVM

|Capa|Archivos|Qué hace|
|-|-|-|
|🟢 **Model**|`Track` · `SearchResponse` · `APIState` · `MediaType` · `SortOption`|Los datos|
|⚙️ **Service**|`APIService` · `APIError`|Pide los datos a la API (`URLSession` + `async/await`)|
|🟣 **ViewModel**|`SearchStore` → `SongStore` / `MusicVideoStore` · `FavoritesStore`|Estado y lógica (`@Observable`)|
|🩷 **View**|`ContentView` · `SongsView` · `MusicVideosView` · `FavoritesView` · `SearchResultsView` · detalles y componentes|La interfaz|
|🟠 **App**|`iTunesSearchApp`|Crea los Stores y los comparte con `.environment`|

---

## 🚀 Cómo ejecutarla

1. Clonar el repositorio
2. Abrir `iTunesSearch.xcodeproj` con **Xcode 26**
3. Elegir un simulador de iPhone y pulsar ▶️


