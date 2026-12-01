# Newsly

Aplicación móvil de noticias construida con Flutter que consume la API de The Guardian.  

## Demostración

<table>
  <tr>
    <td><b>Pantalla principal</b></td>
    <td><b>Busqueda</b></td>
    <td><b>Favoritos</b></td>
  </tr>
      <tr>
      <td><img width="369" height="789" alt="Pantalla_principal" src="https://github.com/user-attachments/assets/e17b1abd-bdbe-4fe3-8c74-19fba39cef8a" /></td>
       <td><img width="368" height="789" alt="Pantalla_busqueda" src="https://github.com/user-attachments/assets/b2256dc5-5e75-4ec4-ae7b-71144b344719" /></td>
       <td><img width="366" height="791" alt="Favoritos" src="https://github.com/user-attachments/assets/1c12adf9-efa8-40b4-ae6f-f20410f74527" /></td>
   </tr>
</table>

## Características principales

- **Inicio**: Noticia destacada + lista de artículos por sección
- **Búsqueda** con debounce (evita peticiones innecesarias)
- **Detalle de artículo** con tiempo estimado de lectura
- **Favoritos offline** (Hive) — se pueden leer sin conexión
- **Pull-to-refresh** que conserva los datos anteriores mientras recarga
- **Navegación adaptable**: Bottom Navigation en móvil / Navigation Rail en tablet
- Manejo diferenciado de errores (sin conexión, timeout, cuota, API key inválida, etc.)

## Stack tecnológico

| Tecnología | Uso |
|------------|-----|
| Flutter + Dart | Framework |
| flutter_bloc | Manejo de estado |
| GetIt | Inyección de dependencias |
| Dio | Cliente HTTP |
| Hive | Persistencia local (favoritos) |
| dartz | Manejo de errores (`Either`) |
| go_router | Navegación |
| Equatable | Comparación de estados y entidades |

## Arquitectura

El proyecto sigue **Clean Architecture** organizada por features:

lib/

├── core/                   Infraestructura compartida

│   ├── di/                 Inyección de dependencias (GetIt)

│   ├── error/              Failure + manejo de errores

│   ├── network/            Cliente Dio + interceptor

│   └── usecases/           BaseUseCase

│

└── features/news/

├── domain/             Entidades, contratos y casos de uso

├── data/               Data sources (API + Hive), models y repositorio

└── presentation/       BLoCs, páginas, widgets y navegación

## Cómo ejecutar

1. Clona el repositorio
2. Crea el archivo `config/.env` a partir de `config/.env.example`
3. Agrega tu API key de [The Guardian Open Platform](https://open-platform.theguardian.com/access/)

```bash
flutter pub get
flutter run
