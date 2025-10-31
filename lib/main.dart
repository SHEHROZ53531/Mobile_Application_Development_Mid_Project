import 'dart:math';
import 'package:flutter/material.dart';
import 'models/quote.dart';

void main() {
  runApp(const InspireMeApp());
}

class InspireMeApp extends StatefulWidget {
  const InspireMeApp({super.key});

  @override
  State<InspireMeApp> createState() => _InspireMeAppState();
}

class _InspireMeAppState extends State<InspireMeApp> {
  MaterialColor _primaryColor = Colors.deepPurple;

  void changeTheme(MaterialColor color) {
    setState(() {
      _primaryColor = color;
    });
  }

  final List<Quote> _quotes = [
    Quote("Believe you can and you're halfway there.", "Theodore Roosevelt"),
    Quote("Push yourself, because no one else is going to do it for you.", "Anonymous"),
    Quote("Dream it. Wish it. Do it.", "Unknown"),
    Quote("Success doesn’t just find you. You have to go out and get it.", "Unknown"),
    Quote("Great things never come from comfort zones.", "Anonymous"),
    Quote("The harder you work, the luckier you get.", "Gary Player"),
  ];

  final List<Quote> _favorites = [];

  void addQuote(Quote quote) {
    setState(() {
      _quotes.add(quote);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'InspireMe+',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: _primaryColor,
        scaffoldBackgroundColor: _primaryColor.shade50,
      ),
      home: MainNavigation(
        quotes: _quotes,
        favorites: _favorites,
        changeTheme: changeTheme,
        onAddQuote: addQuote,
      ),
    );
  }
}

class MainNavigation extends StatefulWidget {
  final List<Quote> quotes;
  final List<Quote> favorites;
  final Function(MaterialColor)? changeTheme;
  final Function(Quote)? onAddQuote;

  const MainNavigation({
    super.key,
    required this.quotes,
    required this.favorites,
    this.changeTheme,
    this.onAddQuote,
  });

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final _pages = [
      QuoteHomePage(
        quotes: widget.quotes,
        favorites: widget.favorites,
        onFavoriteChanged: (quote) {
          if (!widget.favorites.contains(quote)) {
            setState(() {
              widget.favorites.add(quote);
            });
          }
        },
      ),
      FavoritesPage(favorites: widget.favorites),
      SettingsPage(
        changeTheme: widget.changeTheme,
        onAddQuote: widget.onAddQuote,
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("InspireMe+"),
        centerTitle: true,
        elevation: 3,
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Theme.of(context).primaryColor,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Favorites"),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: "Settings"),
        ],
      ),
    );
  }
}

class QuoteHomePage extends StatefulWidget {
  final List<Quote> quotes;
  final List<Quote> favorites;
  final Function(Quote) onFavoriteChanged;

  const QuoteHomePage({
    super.key,
    required this.quotes,
    required this.favorites,
    required this.onFavoriteChanged,
  });

  @override
  State<QuoteHomePage> createState() => _QuoteHomePageState();
}

class _QuoteHomePageState extends State<QuoteHomePage> {
  int _index = 0;

  final List<String> _backgrounds = [
    'assets/images/bg1.png',
    'assets/images/bg2.png',
    'assets/images/bg3.png',
  ];

  String _currentBackground = 'assets/images/bg1.png';

  void _nextQuote() {
    setState(() {
      _index = Random().nextInt(widget.quotes.length);
      _currentBackground = _backgrounds[Random().nextInt(_backgrounds.length)];
    });
  }

  void _addToFavorites() {
    widget.onFavoriteChanged(widget.quotes[_index]);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Added to favorites! ❤️")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentQuote = widget.quotes[_index];

    return Stack(
      children: [
        // Background image
        SizedBox(
          width: double.infinity,
          height: double.infinity,
          child: Image.asset(
            _currentBackground,
            fit: BoxFit.cover,
          ),
        ),
        // Gradient overlay
        Container(
          width: double.infinity,
          height: double.infinity,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Colors.deepPurple.withOpacity(0.7),
                Colors.deepPurple.shade300.withOpacity(0.7),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        // Quote content
        Center(
          child: Padding(
            padding: const EdgeInsets.all(25.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.format_quote, color: Colors.white70, size: 40),
                const SizedBox(height: 20),
                Text(
                  currentQuote.text,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontStyle: FontStyle.italic,
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 15),
                Text(
                  "- ${currentQuote.author}",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 18,
                  ),
                ),
                const SizedBox(height: 30),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton.icon(
                      onPressed: _nextQuote,
                      icon: const Icon(Icons.refresh, color: Colors.white),
                      label: const Text(
                        "Inspire Me 💫",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurpleAccent,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    ElevatedButton.icon(
                      onPressed: _addToFavorites,
                      icon: const Icon(Icons.favorite, color: Colors.white),
                      label: const Text(
                        "Favorite",
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.pinkAccent,
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class FavoritesPage extends StatelessWidget {
  final List<Quote> favorites;
  const FavoritesPage({super.key, required this.favorites});

  @override
  Widget build(BuildContext context) {
    return favorites.isEmpty
        ? const Center(
      child: Text(
        "❤️ Your favorite quotes will appear here.",
        style: TextStyle(fontSize: 18, color: Colors.black54),
        textAlign: TextAlign.center,
      ),
    )
        : ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: favorites.length,
      itemBuilder: (context, index) {
        final quote = favorites[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: ListTile(
            leading: const Icon(Icons.format_quote, color: Colors.deepPurple),
            title: Text(quote.text),
            subtitle: Text("- ${quote.author}"),
          ),
        );
      },
    );
  }
}

class SettingsPage extends StatefulWidget {
  final Function(MaterialColor)? changeTheme;
  final Function(Quote)? onAddQuote;

  const SettingsPage({super.key, this.changeTheme, this.onAddQuote});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final TextEditingController _quoteController = TextEditingController();
  final TextEditingController _authorController = TextEditingController();

  void _addQuote() {
    final text = _quoteController.text.trim();
    final author =
    _authorController.text.trim().isEmpty ? "Anonymous" : _authorController.text.trim();
    if (text.isNotEmpty) {
      widget.onAddQuote?.call(Quote(text, author));
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Quote added successfully! 💡")),
      );
      _quoteController.clear();
      _authorController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Center(
            child: Text(
              "⚙️ Settings",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () => widget.changeTheme?.call(Colors.deepPurple),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurple,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            ),
            child: const Text("Purple Theme", style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: () => widget.changeTheme?.call(Colors.teal),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.teal,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
            ),
            child: const Text("Teal Theme", style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(height: 30),
          const Text("Add a New Quote",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          TextField(
            controller: _quoteController,
            decoration: const InputDecoration(
              labelText: "Quote Text",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _authorController,
            decoration: const InputDecoration(
              labelText: "Author (optional)",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          ElevatedButton(
            onPressed: _addQuote,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepPurpleAccent,
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
            child: const Text("Add Quote", style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(height: 30),
          const Text("About",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          const Text(++

            "This is a Flutter project named InspireMe+.\n"
                "Created by: Shahroz Khalid\n"
                "Technologies used: Flutter, Dart\n"
                "Features: Display quotes, add to favorites, change themes, add new quotes.\n"
                "Purpose: To inspire users with motivational quotes.",
            style: TextStyle(fontSize: 16),
          ),
        ],
      ),
    );
  }
}
