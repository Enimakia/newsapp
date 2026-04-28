# News App

[![Flutter](https://img.shields.io/badge/Flutter-3.11.5+-blue?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.11.5+-blue?logo=dart)](https://dart.dev)
[![License](https://img.shields.io/badge/License-MIT-green)](#license)
[![Platform](https://img.shields.io/badge/Platform-iOS%20%7C%20Android%20%7C%20Web-lightgrey)](#)

A modern, fully-featured Flutter application for browsing and discovering news articles from around the world. Built with clean architecture principles and Material Design 3.

---

## Features

- **Multi-Category News** - Browse news across 7 categories (General, Business, Entertainment, Health, Science, Sports, Technology)
- **Rich Media Display** - View article images, titles, descriptions, and metadata
- **Infinite Scroll** - Seamlessly load more articles as you scroll down
- **Real-time Updates** - Fetch latest articles from NewsAPI.org
- **Error Handling** - Graceful error messages and network error handling
- **Material Design 3** - Modern, responsive UI with Material Design 3 guidelines
- **Secure Configuration** - API key management using environment variables
- **Performance Optimized** - Efficient list rendering with ListView.builder

---

## Prerequisites

Before you begin, ensure you have the following installed:

- **Flutter** 3.11.5 or higher ([Install Flutter](https://flutter.dev/docs/get-started/install))
- **Dart** 3.11.5 or higher (included with Flutter)
- **iOS/Android SDK** (for mobile development)
- **NewsAPI Key** (free API key from [newsapi.org](https://newsapi.org/))

---

## Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/Enimakia/newsapp.git
cd newsapp
```

### 2. Get Your NewsAPI Key

1. Visit [https://newsapi.org/](https://newsapi.org/)
2. Sign up for a free account
3. Copy your API key from the dashboard

### 3. Configure Environment Variables

Create a `.env` file in the root directory by copying `.env.example`:

```bash
cp .env.example .env
```

Then add your API key to `.env`:

```
NEWS_API_KEY=your_api_key_here
```

**Important:** Never commit the `.env` file to version control. It's already in `.gitignore`.

### 4. Install Dependencies

```bash
flutter pub get
```

### 5. Run the App

```bash
flutter run
```

---

## Project Structure

```
newsapp/
├── lib/
│   ├── main.dart                    # App entry point & configuration
│   ├── models/
│   │   └── article.dart             # Article data model with JSON parsing
│   ├── services/
│   │   └── news_service.dart        # NewsAPI service & HTTP client
│   └── widgets/
│       └── news_list.dart           # UI components (NewsList, NewsCard)
├── .env                             # Environment variables (local, not in git)
├── .env.example                     # Template for .env file
├── pubspec.yaml                     # Project dependencies & configuration
├── README.md                        # This file
└── CODE_DOCUMENTATION.md            # Detailed code documentation
```

---

## Configuration

### API Key Management

This project uses `flutter_dotenv` to securely manage API keys:

**Why this approach?**
- API key stays on your machine (not in git repository)
- Different keys for different environments (dev/prod)
- Industry best practice for secret management
- No risk of exposing sensitive data on GitHub

---

## Dependencies

| Package | Version | Purpose |
|---------|---------|---------|
| `flutter` | SDK | Core Flutter framework |
| `http` | ^1.2.1 | HTTP client for API requests |
| `flutter_dotenv` | ^5.1.0 | Environment variable management |
| `url_launcher` | ^6.2.5 | Open URLs in default browser |
| `cupertino_icons` | ^1.0.8 | iOS-style icons |
| `json_annotation` | ^4.9.0 | JSON serialization helper |

---

## Usage

### Browse News by Category

The app displays news articles from various categories. Tap on any article to read the full story in your browser.

**Available Categories:**
- General
- Business
- Entertainment
- Health
- Science
- Sports
- Technology

### Scroll to Load More

The app features infinite scrolling - simply scroll down to load more articles automatically.

### Error Handling

The app handles common errors gracefully:
- **Network Errors** - Shows user-friendly message if internet is unavailable
- **API Errors** - Displays specific error details from NewsAPI
- **Timeout Errors** - Informs user if the request takes too long
- **Missing Images** - Shows placeholder icon if article image fails to load

---

## Architecture

This app follows **clean architecture** principles with clear separation of concerns:

```
┌─────────────────────────────────────┐
│          UI Layer                   │
│  (main.dart, widgets/news_list.dart)│
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│       Service Layer                 │
│   (services/news_service.dart)      │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│       Model Layer                   │
│    (models/article.dart)            │
└──────────────┬──────────────────────┘
               │
┌──────────────▼──────────────────────┐
│    External API (NewsAPI)           │
└─────────────────────────────────────┘
```

**Benefits:**
- Easy to test individual components
- Simple to modify or replace API service
- Scalable for larger projects
- Clear code organization

---

## Development

### Hot Reload

During development, use hot reload to see changes instantly:

```bash
flutter run
# Press 'r' in terminal to hot reload
# Press 'R' for hot restart
```

### Code Documentation

For detailed explanations of every file and line of code, see [CODE_DOCUMENTATION.md](CODE_DOCUMENTATION.md).

---

## Troubleshooting

### API Key Not Found Error

**Problem:** App crashes with "NEWS_API_KEY not found"

**Solution:**
1. Ensure `.env` file exists in project root
2. Verify `.env` contains: `NEWS_API_KEY=your_actual_key`
3. Run `flutter clean && flutter pub get`
4. Restart the app

### Articles Not Loading

**Problem:** Blank screen or "Failed to fetch news"

**Solution:**
1. Check internet connection
2. Verify API key is valid at [newsapi.org](https://newsapi.org/)
3. Check if API quota is exceeded (free tier: 100 requests/day)
4. Try a different category
5. Check console for specific error message

### Image Loading Issues

**Problem:** Articles show placeholder icon instead of images

**Solution:**
- This is normal - some news sources don't provide image URLs
- The app gracefully handles missing images
- No action needed, feature works as designed

---

## Performance

- **Efficient Rendering:** Uses `ListView.builder` for optimal memory usage
- **Network Optimization:** Implements 15-second timeout to prevent hanging requests
- **Error Recovery:** Graceful error handling prevents app crashes
- **Pagination:** Loads articles in batches (20 per page)

---

## Security

- API key stored locally in `.env` (not in repository)
- HTTPS only for all API calls
- No user data collection
- No analytics tracking
- No ads or third-party tracking

---

## Building for Production

### iOS

```bash
flutter build ios --release
```

### Android

```bash
flutter build apk --release
# or for app bundle
flutter build appbundle --release
```

### Web

```bash
flutter build web --release
```

---

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

---

## 🤝 Contributing

Contributions are welcome! Feel free to:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## 📚 Resources

- [Flutter Documentation](https://flutter.dev/docs)
- [Dart Documentation](https://dart.dev/guides)
- [NewsAPI Documentation](https://newsapi.org/docs)
- [Material Design 3](https://m3.material.io/)

---

## 👨‍💻 Author

**Enimakia**
- GitHub: [@Enimakia](https://github.com/Enimakia)
- Repository: [newsapp](https://github.com/Enimakia/newsapp)

---

## 📞 Support

For issues, questions, or suggestions, please:
- Open an [Issue](https://github.com/Enimakia/newsapp/issues)
- Check existing [Discussions](https://github.com/Enimakia/newsapp/discussions)
- Review [CODE_DOCUMENTATION.md](CODE_DOCUMENTATION.md) for detailed code explanations

---

## 🎓 Learning Resources

This project demonstrates:
- ✅ Clean architecture in Flutter
- ✅ State management with `setState`
- ✅ Async/await patterns
- ✅ Error handling best practices
- ✅ Environment variable management
- ✅ API integration with null safety
- ✅ Material Design 3 implementation
- ✅ Infinite scroll pagination

Perfect for learning Flutter development concepts!

---

<div align="center">

**Made with ❤️ using Flutter**

⭐ If you found this helpful, please consider giving it a star!

</div>
    news_service.dart    # API service for fetching news
  widgets/
    news_list.dart       # News list and card widgets
```

## Dependencies

- `http`: For making HTTP requests to the NewsAPI
- `json_annotation`: For JSON serialization support

## API Usage

This app uses the NewsAPI v2 endpoints:
- `/v2/top-headlines`: Get top headlines by country and category
- Supports categories: general, business, entertainment, health, science, sports, technology

## Contributing

Feel free to submit issues and enhancement requests!
