# News App Code Documentation

This document provides detailed line-by-line explanations of all code files in the news application.

---

## 📁 lib/models/article.dart

### Purpose
Defines the data model for news articles with JSON parsing capabilities.

### Line-by-Line Explanation

```dart
class Article {
  final String title;           // Line 4: Article headline/title
  final String description;       // Line 5: Brief article description
  final String url;              // Line 6: Full URL to article
  final String urlToImage;       // Line 7: Image URL for article thumbnail
  final String publishedAt;       // Line 8: Publication timestamp
  final String source;           // Line 9: News source name
  final String author;            // Line 10: Article author name

  Article({                     // Line 12: Constructor with required parameters
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
    required this.source,
    required this.author,
  });

  factory Article.fromJson(Map<String, dynamic> json) {  // Line 22: JSON factory constructor
    return Article(              // Line 23: Create Article from JSON
      title: json['title'] ?? 'No title',           // Line 24: Handle null titles
      description: json['description'] ?? 'No description', // Line 25: Handle null descriptions
      url: json['url'] ?? '',                       // Line 26: Handle null URLs
      urlToImage: json['urlToImage'] ?? '',           // Line 27: Handle null image URLs
      publishedAt: json['publishedAt'] ?? '',           // Line 28: Handle null dates
      source: json['source']?['name'] ?? 'Unknown', // Line 29: Extract source name safely
      author: json['author'] ?? 'Unknown',             // Line 30: Handle null authors
    );
  }
}
```

**Key Features:**
- Null-safe JSON parsing with fallback values
- Immutable data structure with final fields
- Factory pattern for JSON deserialization

---

## 📁 lib/services/news_service.dart

### Purpose
Handles API communication with NewsAPI.org for fetching news articles.

### Line-by-Line Explanation

```dart
import 'dart:async';                    // Line 1: Async operations support
import 'dart:convert';                  // Line 2: JSON encoding/decoding
import 'dart:io';                     // Line 3: Network exception handling
import 'package:http/http.dart' as http; // Line 4: HTTP requests
import '../models/article.dart';           // Line 5: Article model import

class NewsService {
  static const String _baseUrl = 'https://newsapi.org/v2';  // Line 8: API base URL
  static const String _apiKey = 'bb34c3a12f72455a9f47385d2c552e5c'; // Line 9: API key

  Future<List<Article>> fetchTopHeadlines() async {  // Line 11: Fetch top headlines
    try {
      final url = '$_baseUrl/top-headlines?country=us&apiKey=$_apiKey'; // Line 13: Build URL
      
      final response = await http.get(Uri.parse(url)) // Line 15: Make HTTP request
          .timeout(const Duration(seconds: 15)); // Line 16: 15-second timeout

      if (response.statusCode == 200) {  // Line 19: Check success status
        final Map<String, dynamic> data = json.decode(response.body); // Line 20: Parse JSON
        final List<dynamic> articles = data['articles']; // Line 21: Extract articles

        return articles.map((article) => Article.fromJson(article)).toList(); // Line 23: Convert to Article objects
      } else {
        throw Exception('HTTP Error: ${response.statusCode} - ${response.body}'); // Line 27: Error handling
      }
    } on SocketException {  // Line 29: Network error handling
      throw Exception('Network error: Unable to connect to server. Please check your internet connection.'); // Line 31
    } on TimeoutException {  // Line 33: Timeout handling
      throw Exception('Request timeout: The server took too long to respond.'); // Line 34
    } catch (e) {  // Line 36: General error handling
      throw Exception('Failed to fetch news: $e'); // Line 37
    }
  }

  Future<List<Article>> fetchNewsByCategory(String category, {int page = 1, int pageSize = 20}) async { // Line 40: Paginated fetch
    try {
      final url = '$_baseUrl/top-headlines?country=us&category=$category&apiKey=$_apiKey&page=$page&pageSize=$pageSize'; // Line 43: Build paginated URL
      
      final response = await http.get(Uri.parse(url)) // Line 45: Make request
          .timeout(const Duration(seconds: 15)); // Line 47: Timeout

      if (response.statusCode == 200) {  // Line 50: Check success
        final Map<String, dynamic> data = json.decode(response.body); // Line 51: Parse JSON
        final List<dynamic> articles = data['articles']; // Line 52: Extract articles

        return articles.map((article) => Article.fromJson(article)).toList(); // Line 54: Convert to objects
      } else {
        throw Exception('HTTP Error: ${response.statusCode} - ${response.body}'); // Line 58: Error handling
      }
    } on SocketException {  // Line 60: Network errors
      throw Exception('Network error: Unable to connect to the server. Please check your internet connection.'); // Line 62
    } on TimeoutException {  // Line 64: Timeouts
      throw Exception('Request timeout: The server took too long to respond.'); // Line 65
    } catch (e) {  // Line 67: General errors
      throw Exception('Failed to fetch news: $e'); // Line 68
    }
  }
}
```

**Key Features:**
- Paginated API requests with configurable page size
- Comprehensive error handling for network issues
- 15-second timeout for all requests
- Null-safe JSON parsing

---

## 📁 lib/widgets/news_list.dart

### Purpose
UI components for displaying news articles in a scrollable list.

### Line-by-Line Explanation

```dart
import 'package:flutter/material.dart'; // Line 1: Material Design components
import '../models/article.dart';      // Line 2: Article model

class NewsList extends StatelessWidget {  // Line 4: List widget
  final List<Article> articles;        // Line 5: Article list
  final ScrollController? scrollController; // Line 6: Scroll controller for infinite scroll

  const NewsList({super.key, required this.articles, this.scrollController}); // Line 8: Constructor

  @override
  Widget build(BuildContext context) {  // Line 10: Build method
    return ListView.builder(  // Line 12: Efficient list builder
      controller: scrollController,    // Line 13: Attach scroll controller
      itemCount: articles.length,     // Line 14: Item count
      itemBuilder: (context, index) {  // Line 15: Item builder
        final article = articles[index];  // Line 16: Get article
        return NewsCard(article: article);  // Line 17: Return card widget
      },
    );
  }
}

class NewsCard extends StatelessWidget {  // Line 21: Individual article card
  final Article article;             // Line 22: Article data

  const NewsCard({super.key, required this.article}); // Line 24: Constructor

  @override
  Widget build(BuildContext context) {  // Line 26: Build method
    return Card(  // Line 28: Card container
      margin: const EdgeInsets.all(8.0),  // Line 29: Spacing
      child: Column(  // Line 30: Vertical layout
        crossAxisAlignment: CrossAxisAlignment.start,  // Line 31: Left alignment
        children: [
          if (article.urlToImage.isNotEmpty)  // Line 33: Conditional image
            ClipRRect(  // Line 34: Rounded corners
              borderRadius: const BorderRadius.vertical(top: Radius.circular(8.0)), // Line 35: Top radius
              child: Image.network(  // Line 36: Network image
                article.urlToImage,     // Line 37: Image URL
                height: 200,            // Line 38: Fixed height
                width: double.infinity,    // Line 39: Full width
                fit: BoxFit.cover,         // Line 40: Cover fit
                errorBuilder: (context, error, stackTrace) {  // Line 41: Error handling
                  return Container(  // Line 42: Fallback container
                    height: 200,          // Line 43: Same height
                    color: Colors.grey[300], // Line 44: Grey background
                    child: const Center(  // Line 45: Center content
                      child: Icon(Icons.image_not_supported, size: 50), // Line 46: Error icon
                    ),
                  );
                },
              ),
            ),
          Padding(  // Line 52: Content padding
            padding: const EdgeInsets.all(16.0),  // Line 53: 16px padding
            child: Column(  // Line 54: Content column
              crossAxisAlignment: CrossAxisAlignment.start,  // Line 55: Left align
              children: [
                Text(  // Line 57: Source text
                  article.source,           // Line 58: Source name
                  style: TextStyle(          // Line 59: Text style
                    fontSize: 12,           // Line 60: Small font
                    color: Colors.grey[600], // Line 61: Grey color
                    fontWeight: FontWeight.w500, // Line 62: Medium weight
                  ),
                ),
                const SizedBox(height: 8),  // Line 65: Vertical spacing
                Text(  // Line 66: Article title
                  article.title,             // Line 67: Title text
                  style: const TextStyle(     // Line 68: Title style
                    fontSize: 16,           // Line 69: Larger font
                    fontWeight: FontWeight.bold, // Line 70: Bold weight
                  ),
                  maxLines: 2,             // Line 71: Max 2 lines
                  overflow: TextOverflow.ellipsis, // Line 72: Ellipsis for overflow
                ),
                const SizedBox(height: 8),  // Line 74: Spacing
                Text(  // Line 75: Description text
                  article.description,         // Line 76: Description
                  style: TextStyle(            // Line 77: Description style
                    fontSize: 14,           // Line 78: Medium font
                    color: Colors.grey[700], // Line 79: Dark grey
                  ),
                  maxLines: 3,             // Line 80: Max 3 lines
                  overflow: TextOverflow.ellipsis, // Line 81: Ellipsis
                ),
                const SizedBox(height: 8),  // Line 83: Spacing
                Row(  // Line 84: Author/date row
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,  // Line 85: Space between
                  children: [
                    Expanded(  // Line 86: Expand author text
                      child: Text(  // Line 87: Author text
                        article.author,      // Line 88: Author name
                        style: TextStyle(    // Line 89: Author style
                          fontSize: 12,       // Line 90: Small font
                          color: Colors.grey[600], // Line 91: Grey color
                        ),
                        overflow: TextOverflow.ellipsis, // Line 92: Handle overflow
                        maxLines: 1,        // Line 93: Single line
                      ),
                    ),
                    const SizedBox(width: 8),  // Line 94: Horizontal spacing
                    Text(  // Line 95: Date text
                      _formatDate(article.publishedAt), // Line 96: Formatted date
                      style: TextStyle(      // Line 97: Date style
                        fontSize: 12,       // Line 98: Small font
                        color: Colors.grey[600], // Line 99: Grey color
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(String dateString) {  // Line 112: Date formatting method
    try {
      final date = DateTime.parse(dateString);  // Line 113: Parse date string
      final now = DateTime.now();           // Line 114: Current time
      final difference = now.difference(date); // Line 115: Time difference

      if (difference.inDays > 0) {  // Line 116: Days ago
        return '${difference.inDays} day${difference.inDays == 1 ? '' : 's'} ago'; // Line 117
      } else if (difference.inHours > 0) {  // Line 118: Hours ago
        return '${difference.inHours} hour${difference.inHours == 1 ? '' : 's'} ago'; // Line 119
      } else if (difference.inMinutes > 0) {  // Line 120: Minutes ago
        return '${difference.inMinutes} minute${difference.inMinutes == 1 ? '' : 's'} ago'; // Line 121
      } else {  // Line 122: Just now
        return 'Just now'; // Line 123
      }
    } catch (e) {  // Line 124: Error handling
      return dateString; // Line 125: Return original
    }
  }
}
```

**Key Features:**
- Responsive card layout with images
- Text overflow handling with ellipsis
- Smart date formatting (relative time)
- Error handling for failed images
- Clean Material Design styling

---

## 📁 lib/main.dart

### Purpose
Main application entry point with infinite scroll pagination and clean UI.

### Line-by-Line Explanation

```dart
import 'package:flutter/material.dart'; // Line 1: Flutter material
import 'models/article.dart';          // Line 2: Article model
import 'services/news_service.dart';     // Line 3: API service
import 'widgets/news_list.dart';        // Line 4: List widgets

void main() {  // Line 6: App entry point
  runApp(const NewsApp());  // Line 7: Start app
}

class NewsApp extends StatelessWidget {  // Line 10: Root widget
  const NewsApp({super.key});  // Line 11: Constructor

  @override
  Widget build(BuildContext context) {  // Line 13: Build method
    return MaterialApp(  // Line 14: App configuration
      title: 'News App',  // Line 15: App title
      theme: ThemeData(  // Line 16: Theme configuration
        colorScheme: .fromSeed(seedColor: Colors.blue), // Line 17: Blue theme
        useMaterial3: true,  // Line 18: Material 3 design
      ),
      home: const NewsHomePage(),  // Line 19: Home page
      debugShowCheckedModeBanner: false,  // Line 20: No debug banner
    );
  }
}

class NewsHomePage extends StatefulWidget {  // Line 24: Home page widget
  const NewsHomePage({super.key});  // Line 25: Constructor

  @override
  State<NewsHomePage> createState() => _NewsHomePageState();  // Line 27: Create state
}

class _NewsHomePageState extends State<NewsHomePage> {  // Line 29: State class
  final NewsService _newsService = NewsService();  // Line 30: Service instance
  final ScrollController _scrollController = ScrollController();  // Line 31: Scroll control
  List<Article> _articles = [];  // Line 32: Articles list
  bool _isLoading = false;  // Line 33: Loading state
  bool _isLoadingMore = false;  // Line 34: Pagination loading
  String? _error;  // Line 35: Error state
  String _selectedCategory = 'general';  // Line 36: Selected category
  int _currentPage = 1;  // Line 37: Current page
  bool _hasMore = true;  // Line 38: More articles available

  final List<String> _categories = [  // Line 40: Available categories
    'general',      // Line 41: General news
    'business',     // Line 42: Business news
    'entertainment', // Line 43: Entertainment
    'health',       // Line 44: Health news
    'science',      // Line 45: Science news
    'sports',       // Line 46: Sports news
    'technology',   // Line 47: Technology news
  ];

  @override
  void initState() {  // Line 50: Initialization
    super.initState();  // Line 51: Parent init
    _loadNews();  // Line 52: Load initial news
    _scrollController.addListener(_onScroll);  // Line 53: Add scroll listener
  }

  @override
  void dispose() {  // Line 55: Cleanup
    _scrollController.dispose();  // Line 56: Dispose controller
    super.dispose();  // Line 57: Parent dispose
  }

  void _onScroll() {  // Line 59: Scroll handler
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {  // Line 60: Near bottom
      if (!_isLoadingMore && _hasMore && !_isLoading) {  // Line 61: Check conditions
        _loadMoreNews();  // Line 62: Load more articles
      }
    }
  }

  Future<void> _loadNews() async {  // Line 64: Load initial news
    setState(() {  // Line 65: Update state
      _isLoading = true;  // Line 66: Set loading
      _error = null;  // Line 67: Clear error
      _currentPage = 1;  // Line 68: Reset page
      _hasMore = true;  // Line 69: Reset more flag
      _articles = [];  // Line 70: Clear articles
    });

    try {
      final articles = await _newsService.fetchNewsByCategory(  // Line 73: Fetch articles
        _selectedCategory,
        page: _currentPage,  // Line 74: Specify page
      );
      setState(() {  // Line 76: Update state
        _articles = articles;  // Line 77: Set articles
        _isLoading = false;  // Line 78: Clear loading
        _hasMore = articles.length >= 20;  // Line 79: Check for more
      });
    } catch (e) {  // Line 81: Error handling
      setState(() {  // Line 82: Update error state
        _error = e.toString();  // Line 83: Set error
        _isLoading = false;  // Line 84: Clear loading
      });
    }
  }

  Future<void> _loadMoreNews() async {  // Line 87: Load more articles
    if (_isLoadingMore || !_hasMore) return;  // Line 88: Prevent duplicates

    setState(() {  // Line 90: Update loading state
      _isLoadingMore = true;  // Line 91: Set pagination loading
    });

    try {
      _currentPage++;  // Line 93: Increment page
      final newArticles = await _newsService.fetchNewsByCategory(  // Line 94: Fetch next page
        _selectedCategory,
        page: _currentPage,  // Line 95: Current page
      );
      
      setState(() {  // Line 98: Update state
        _articles.addAll(newArticles);  // Line 99: Append articles
        _isLoadingMore = false;  // Line 100: Clear pagination loading
        _hasMore = newArticles.length >= 20;  // Line 101: Check for more
      });
    } catch (e) {  // Line 103: Error handling
      setState(() {  // Line 104: Update error state
        _isLoadingMore = false;  // Line 105: Clear loading
        _currentPage--;  // Line 106: Revert page on error
      });
    }
  }

  @override
  Widget build(BuildContext context) {  // Line 109: Build UI
    return Scaffold(  // Line 110: Scaffold layout
      backgroundColor: Colors.grey[50],  // Line 111: Light grey background
      appBar: AppBar(  // Line 112: App bar
        elevation: 0,  // Line 113: No shadow
        backgroundColor: Colors.white,  // Line 114: White background
        foregroundColor: Colors.black87,  // Line 115: Dark text
        title: Row(  // Line 116: Custom title
          children: [
            Icon(  // Line 108: App icon
              Icons.article,  // Line 109: News icon
              color: Theme.of(context).primaryColor,  // Line 110: Theme color
              size: 28,  // Line 111: Icon size
            ),
            const SizedBox(width: 12),  // Line 112: Spacing
            const Text(  // Line 113: App title
              'News Hub',  // Line 114: App name
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24), // Line 115: Title style
            ),
          ],
        ),
        actions: [  // Line 119: App bar actions
          IconButton(  // Line 120: Refresh button
            icon: Icon(Icons.refresh, color: Theme.of(context).primaryColor), // Line 121
            onPressed: _loadNews,  // Line 122: Refresh action
          ),
        ],
      ),
      body: Column(  // Line 126: Body layout
        children: [
          _buildCategorySelector(),  // Line 127: Category selector
          Expanded(child: _buildContent()),  // Line 128: Main content
        ],
      ),
    );
  }

  Widget _buildCategorySelector() {  // Line 131: Category selector widget
    return Container(  // Line 132: Container
      height: 70,  // Line 133: Fixed height
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12), // Line 134: Padding
      decoration: BoxDecoration(  // Line 135: Decoration
        color: Colors.white,  // Line 136: White background
        boxShadow: [  // Line 137: Shadow
          BoxShadow(  // Line 138: Shadow definition
            color: Colors.black.withValues(alpha: 0.05), // Line 139: Light shadow
            blurRadius: 10,  // Line 140: Blur radius
            offset: const Offset(0, 2),  // Line 141: Shadow offset
          ),
        ],
      ),
      child: ListView.builder(  // Line 143: Horizontal list
        scrollDirection: Axis.horizontal,  // Line 144: Horizontal scroll
        itemCount: _categories.length,  // Line 145: Category count
        itemBuilder: (context, index) {  // Line 146: Item builder
          final category = _categories[index];  // Line 147: Get category
          final isSelected = category == _selectedCategory;  // Line 148: Check selection

          return Padding(  // Line 150: Category chip
            padding: const EdgeInsets.only(right: 8),  // Line 151: Right padding
            child: FilterChip(  // Line 152: Filter chip
              label: Text(  // Line 153: Chip label
                category.capitalize(),  // Line 154: Capitalized name
                style: TextStyle(  // Line 155: Label style
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal, // Line 156: Bold if selected
                  fontSize: 14,  // Line 157: Font size
                ),
              ),
              selected: isSelected,  // Line 158: Selection state
              onSelected: (selected) {  // Line 159: Selection handler
                if (selected) {  // Line 160: If selected
                  setState(() {  // Line 161: Update state
                    _selectedCategory = category;  // Line 162: Set category
                  });
                  _loadNews();  // Line 163: Load news
                }
              },
              backgroundColor: Colors.grey[100],  // Line 164: Background color
              selectedColor: Theme.of(context).primaryColor.withValues(alpha: 0.15), // Line 165: Selected color
              checkmarkColor: Theme.of(context).primaryColor,  // Line 166: Checkmark color
              side: BorderSide(  // Line 167: Border
                color: isSelected ? Theme.of(context).primaryColor : Colors.grey[300]!, // Line 168: Border color
                width: 1,  // Line 169: Border width
              ),
              shape: RoundedRectangleBorder(  // Line 170: Shape
                borderRadius: BorderRadius.circular(20),  // Line 171: Rounded corners
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildContent() {  // Line 176: Content builder
    if (_isLoading) {  // Line 177: Initial loading
      return const Center(  // Line 178: Center loading
        child: Column(  // Line 179: Vertical layout
          mainAxisAlignment: MainAxisAlignment.center,  // Line 180: Center content
          children: [
            CircularProgressIndicator(),  // Line 181: Loading spinner
            SizedBox(height: 16),  // Line 182: Spacing
            Text(  // Line 183: Loading text
              'Loading latest news...',  // Line 184: Loading message
              style: TextStyle(fontSize: 16, color: Colors.grey), // Line 185: Text style
            ),
          ],
        ),
      );
    }

    if (_error != null) {  // Line 188: Error state
      return Center(  // Line 189: Center error
        child: Padding(  // Line 190: Padding
          padding: const EdgeInsets.all(32.0),  // Line 191: 32px padding
          child: Column(  // Line 192: Vertical layout
            mainAxisAlignment: MainAxisAlignment.center,  // Line 193: Center content
            children: [
              Container(  // Line 194: Error icon container
                padding: const EdgeInsets.all(20),  // Line 195: Icon padding
                decoration: BoxDecoration(  // Line 196: Icon decoration
                  color: Colors.red.withValues(alpha: 0.1),  // Line 197: Light red
                  shape: BoxShape.circle,  // Line 198: Circle shape
                ),
                child: Icon(Icons.wifi_off, size: 48, color: Colors.red[400]), // Line 199: WiFi icon
              ),
              const SizedBox(height: 24),  // Line 200: Spacing
              Text(  // Line 201: Error title
                'Connection Error',  // Line 202: Error title
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(  // Line 203: Title style
                  fontWeight: FontWeight.bold,  // Line 204: Bold weight
                ),
              ),
              const SizedBox(height: 12),  // Line 205: Spacing
              Text(  // Line 206: Error message
                _error!.contains('SocketException')  // Line 207: Check error type
                    ? 'Unable to connect to news server. Please check your internet connection.'  // Line 208: Network error
                    : 'Failed to load news. Please try again.',  // Line 209: General error
                textAlign: TextAlign.center,  // Line 210: Center text
                style: TextStyle(color: Colors.grey[600], fontSize: 14), // Line 211: Message style
              ),
              const SizedBox(height: 24),  // Line 212: Spacing
              ElevatedButton.icon(  // Line 213: Retry button
                onPressed: _loadNews,  // Line 214: Retry action
                icon: const Icon(Icons.refresh),  // Line 215: Refresh icon
                label: const Text('Retry'),  // Line 216: Button text
                style: ElevatedButton.styleFrom(  // Line 217: Button style
                  backgroundColor: Theme.of(context).primaryColor,  // Line 218: Theme color
                  foregroundColor: Colors.white,  // Line 219: White text
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12), // Line 220: Padding
                  shape: RoundedRectangleBorder(  // Line 221: Button shape
                    borderRadius: BorderRadius.circular(25),  // Line 222: Rounded corners
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (_articles.isEmpty) {  // Line 227: Empty state
      return Center(  // Line 228: Center empty state
        child: Column(  // Line 229: Vertical layout
          mainAxisAlignment: MainAxisAlignment.center,  // Line 230: Center content
          children: [
            Container(  // Line 231: Empty icon container
              padding: const EdgeInsets.all(20),  // Line 232: Icon padding
              decoration: BoxDecoration(  // Line 233: Icon decoration
                color: Colors.grey.withValues(alpha: 0.1),  // Line 234: Light grey
                shape: BoxShape.circle,  // Line 235: Circle shape
              ),
              child: Icon(  // Line 236: Empty icon
                Icons.article_outlined,  // Line 237: Article icon
                size: 48,  // Line 238: Icon size
                color: Colors.grey[400],  // Line 239: Grey color
              ),
            ),
            const SizedBox(height: 20),  // Line 240: Spacing
            Text(  // Line 241: Empty message
              'No articles found',  // Line 242: Message text
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(  // Line 243: Message style
                fontWeight: FontWeight.bold,  // Line 244: Bold weight
              ),
            ),
            const SizedBox(height: 8),  // Line 245: Spacing
            Text(  // Line 246: Help text
              'Try selecting a different category',  // Line 247: Help message
              style: TextStyle(color: Colors.grey[600]),  // Line 248: Help style
            ),
          ],
        ),
      );
    }

    return Column(  // Line 252: Main content layout
      children: [
        Expanded(  // Line 253: Expand news list
          child: NewsList(  // Line 254: News list widget
            articles: _articles,  // Line 255: Article data
            scrollController: _scrollController,  // Line 256: Scroll controller
          ),
        ),
        if (_isLoadingMore)  // Line 257: Pagination loading
          Container(  // Line 258: Loading container
            padding: const EdgeInsets.all(16),  // Line 259: Padding
            child: const Center(  // Line 260: Center loading
              child: CircularProgressIndicator(),  // Line 261: Loading spinner
            ),
          ),
      ],
    );
  }
}

extension StringExtension on String {  // Line 274: String extension
  String capitalize() {  // Line 275: Capitalize method
    return "${this[0].toUpperCase()}${substring(1)}";  // Line 276: Capitalize first letter
  }
}
```

**Key Features:**
- Infinite scroll pagination with 200px trigger
- Clean Material Design with custom styling
- Comprehensive error handling and loading states
- Category-based news filtering
- Responsive layout with proper overflow handling

---

## 📁 pubspec.yaml

### Purpose
Flutter project configuration and dependencies.

### Key Dependencies Explained

```yaml
dependencies:
  flutter:
    sdk: flutter              # Flutter SDK
  cupertino_icons: ^1.0.8     # iOS-style icons
  http: ^1.2.1                 # HTTP requests for API calls
  json_annotation: ^4.9.0        # JSON serialization annotations

dev_dependencies:
  flutter_test:
    sdk: flutter              # Testing framework
  flutter_lints: ^6.0.0           # Code quality lints
```

---

## 🏗️ Architecture Summary

### Data Flow
1. **User scrolls** → `_onScroll()` detects near-bottom → `_loadMoreNews()`
2. **Category change** → `_loadNews()` resets pagination → fetches page 1
3. **API calls** → `NewsService` → JSON parsing → `Article` objects
4. **UI updates** → `setState()` rebuilds widgets with new data

### State Management
- `_articles`: Complete list of loaded articles
- `_isLoading`: Initial loading state
- `_isLoadingMore`: Pagination loading state  
- `_currentPage`: Current page number
- `_hasMore`: Whether more articles available
- `_error`: Error message if any

### Error Handling
- Network errors: SocketException handling
- Timeouts: 15-second timeout with retry
- API errors: HTTP status code checking
- UI errors: Graceful fallbacks and user feedback

---

## 🎯 Key Features Implemented

1. **Infinite Scroll Pagination**
   - Automatic loading when 200px from bottom
   - Prevents duplicate requests
   - Loading indicators for pagination

2. **Clean Material Design**
   - Custom app bar with branding
   - Card-based article layout
   - Proper spacing and shadows

3. **Robust Error Handling**
   - Network connectivity detection
   - Timeout management
   - User-friendly error messages

4. **Responsive UI**
   - Text overflow handling
   - Flexible layouts
   - Loading and empty states

5. **Category Filtering**
   - Horizontal scrollable categories
   - Visual selection feedback
   - Instant category switching

This documentation provides a comprehensive understanding of how the news app is structured and functions.
