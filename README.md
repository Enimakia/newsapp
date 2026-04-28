# News App

A Flutter news application that fetches and displays articles from the NewsAPI.

## Features

- Browse news by category (General, Business, Entertainment, Health, Science, Sports, Technology)
- View article images, titles, descriptions, and metadata
- Pull-to-refresh functionality
- Error handling and loading states
- Responsive Material Design UI

## Setup

### 1. Get NewsAPI Key

1. Visit [NewsAPI.org](https://newsapi.org/)
2. Sign up for a free account
3. Get your API key

### 2. Configure API Key

Open `lib/services/news_service.dart` and replace `YOUR_API_KEY_HERE` with your actual API key:

```dart
static const String _apiKey = 'your_actual_api_key_here';
```

### 3. Install Dependencies

Run the following command to install required packages:

```bash
flutter pub get
```

### 4. Run the App

```bash
flutter run
```

## Project Structure

```
lib/
  main.dart              # App entry point and main UI
  models/
    article.dart         # Article data model
  services/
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
