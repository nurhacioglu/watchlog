import 'package:flutter/material.dart';
import 'models/media_item.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/search_screen.dart';
import 'screens/watchlist_screen.dart';

void main() {
  runApp(const WatchLogApp());
}

class WatchLogApp extends StatelessWidget {
  const WatchLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'WatchLog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.indigo, useMaterial3: true),
      home: const MainShell(),
    );
  }
}

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _currentIndex = 0;
  final Set<String> _watchlistIds = {'1'};

  void _toggleWatchlist(MediaItem item) {
    setState(() {
      if (_watchlistIds.contains(item.id)) {
        _watchlistIds.remove(item.id);
      } else {
        _watchlistIds.add(item.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const titles = ['Keşfet', 'Ara', 'Listem', 'Profil'];
    final screens = [
      HomeScreen(watchlistIds: _watchlistIds, onToggleWatchlist: _toggleWatchlist),
      SearchScreen(watchlistIds: _watchlistIds, onToggleWatchlist: _toggleWatchlist),
      WatchlistScreen(watchlistIds: _watchlistIds, onToggleWatchlist: _toggleWatchlist),
      ProfileScreen(savedCount: _watchlistIds.length),
    ];

    return Scaffold(
      appBar: AppBar(title: Text('WatchLog — ${titles[_currentIndex]}')),
      body: screens[_currentIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _currentIndex,
        onDestinationSelected: (index) => setState(() => _currentIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Keşfet'),
          NavigationDestination(icon: Icon(Icons.search), label: 'Ara'),
          NavigationDestination(icon: Icon(Icons.bookmarks_outlined), label: 'Listem'),
          NavigationDestination(icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
    );
  }
}