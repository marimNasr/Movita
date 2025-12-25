# Movita - TMDB Movies App

A comprehensive Flutter application that showcases movies, TV shows, and people using The Movie Database (TMDB) API. Built with clean architecture principles and modern Flutter practices.

## Features

### 🎬 Movies
- **Popular Movies** - Browse trending and popular movies
- **Top Rated Movies** - Discover critically acclaimed films
- **Upcoming Movies** - See what's coming to theaters
- **Now Playing Movies** - Currently showing in theaters
- **Movie Details** - Comprehensive movie information including:
  - Cast and crew details
  - Trailers and videos
  - Reviews and ratings
  - Similar and recommended movies
  - Images and backdrops

### 📺 TV Shows
- **Popular TV Shows** - Trending television series
- **Top Rated TV Shows** - Highest rated shows
- **Airing Today** - Shows airing today
- **On The Air** - Currently airing shows
- **TV Show Details** - Detailed information including:
  - Cast and crew
  - Seasons and episodes
  - Reviews and ratings
  - Similar and recommended shows

### 🔍 Search & Discovery
- **Multi-search** - Search across movies, TV shows, and people
- **Advanced Filters** - Filter by genre, year, rating, etc.
- **Trending Content** - See what's trending daily and weekly
- **Discover Movies** - Advanced discovery with custom filters

### 👥 People
- **Popular People** - Trending actors, directors, and crew
- **Person Details** - Comprehensive profiles including:
  - Biography and personal info
  - Filmography and TV credits
  - Images and photos
  - Social media links

## Architecture

The app follows a clean architecture pattern with clear separation of concerns:

### 📁 Project Structure
```
lib/
├── core/
│   ├── constants/          # App and API constants
│   ├── exceptions/         # Custom exception classes
│   ├── providers/          # State management providers
│   ├── repositories/       # Data access layer
│   ├── routing/           # Navigation and routing
│   ├── services/          # API services
│   └── theme/             # App theming
├── models/                # Data models
└── presentation/
    ├── screens/           # UI screens
    └── widgets/           # Reusable UI components
```

### 🏗️ Architecture Layers

1. **Presentation Layer**
   - Screens and widgets
   - State management with Provider
   - UI/UX components

2. **Business Logic Layer**
   - Providers for state management
   - Repository pattern implementation
   - Error handling

3. **Data Layer**
   - API services
   - Models and data serialization
   - Network communication

### 🔧 Key Technologies

- **Flutter 3.9+** - Cross-platform framework
- **Provider** - State management
- **Go Router** - Navigation and routing
- **HTTP** - API communication
- **Cached Network Image** - Image loading and caching
- **Shimmer** - Loading animations
- **JSON Serialization** - Data parsing

## Getting Started

### Prerequisites

- Flutter SDK 3.9.0 or higher
- Dart SDK 3.0.0 or higher
- TMDB API key

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd movita
   ```

2. **Get dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code**
   ```bash
   flutter packages pub run build_runner build
   ```

4. **Configure API Key**
   - Get your TMDB API key from [TMDB API](https://www.themoviedb.org/settings/api)
   - Update `lib/core/constants/api_constants.dart`:
   ```dart
   static const String apiKey = 'YOUR_TMDB_API_KEY';
   ```

5. **Run the app**
   ```bash
   flutter run
   ```

## API Configuration

The app uses The Movie Database (TMDB) API. To use all features:

1. Create a free account at [TMDB](https://www.themoviedb.org/)
2. Request an API key from [API Settings](https://www.themoviedb.org/settings/api)
3. Replace `YOUR_TMDB_API_KEY` in `api_constants.dart`

### Supported TMDB Endpoints

- **Movies**: Popular, Top Rated, Upcoming, Now Playing, Trending
- **TV Shows**: Popular, Top Rated, Airing Today, On The Air, Trending
- **People**: Popular, Trending, Details with Credits
- **Search**: Multi-search across all content types
- **Discovery**: Advanced filtering and sorting
- **Details**: Comprehensive information with append_to_response

## Features Implementation

### 🎨 UI/UX Features
- **Dark Theme** - Modern dark theme with Material 3
- **Responsive Design** - Works on phones and tablets
- **Loading States** - Shimmer animations for better UX
- **Error Handling** - User-friendly error messages
- **Pull to Refresh** - Refresh content with pull gesture

### 🔄 State Management
- **Provider Pattern** - Clean state management
- **Loading States** - Proper loading indicators
- **Error Handling** - Comprehensive error management
- **Caching** - Efficient data caching

### 🚀 Performance
- **Image Caching** - Cached network images
- **Lazy Loading** - Pagination for large datasets
- **Efficient Navigation** - Go Router for fast navigation
- **Optimized Builds** - Clean architecture for better performance

## Development

### Code Generation
The app uses code generation for JSON serialization. After making changes to models:

```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

### Testing
```bash
flutter test
```

### Building
```bash
# Android
flutter build apk

# iOS
flutter build ios

# Web
flutter build web
```

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- [The Movie Database (TMDB)](https://www.themoviedb.org/) for providing the API
- [Flutter Team](https://flutter.dev/) for the amazing framework
- [Material Design](https://material.io/) for design guidelines

## Roadmap

### Upcoming Features
- [ ] User authentication and favorites
- [ ] Watchlist functionality
- [ ] Reviews and ratings
- [ ] Social features
- [ ] Offline support
- [ ] Push notifications
- [ ] Advanced search filters
- [ ] Content recommendations

### Technical Improvements
- [ ] Unit and widget tests
- [ ] Integration tests
- [ ] Performance optimizations
- [ ] Accessibility improvements
- [ ] Internationalization (i18n)
- [ ] CI/CD pipeline

---

**Note**: This app is for educational and demonstration purposes. Make sure to respect TMDB's terms of service and API usage guidelines.