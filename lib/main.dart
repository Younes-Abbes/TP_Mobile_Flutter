import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'homescreen.dart';
import 'libraryscreen.dart';
import 'basket_screen.dart';
import 'signup_screen.dart';
import 'detailsscreen.dart';
import 'profile_screen.dart';
import 'intro_screen.dart';
import 'quotes_list_screen.dart';
import 'viewmodels/quote_viewmodel.dart';
import 'models/book.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => QuoteViewModel()),
      ],
      child: const BookStoreApp(),
    ),
  );
}

class BookStoreApp extends StatelessWidget {
  const BookStoreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Store INSAT',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        cardTheme: CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 4,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        cardTheme: CardThemeData(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        appBarTheme: const AppBarTheme(centerTitle: true, elevation: 0),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 4,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      themeMode: ThemeMode.system,
      // Named routes
      initialRoute: '/intro',
      routes: {
        '/intro': (context) => const IntroScreen(),
        '/': (context) => const MainNavigator(),
        '/signup': (context) => const SignUpScreen(),
        '/basket': (context) => const BasketScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/quotes': (context) => const QuotesListScreen(),
      },
      // For routes that need arguments (like DetailScreen)
      onGenerateRoute: (settings) {
        if (settings.name == '/details') {
          final book = settings.arguments as Book;
          return MaterialPageRoute(
            builder: (context) => DetailScreen(book: book),
          );
        }
        return null;
      },
    );
  }
}

class MainNavigator extends StatefulWidget {
  const MainNavigator({super.key});

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  int _currentIndex = 0;
  String _navigationMode = 'bottom'; // 'bottom', 'tab', or 'drawer'

  List<Widget> get _screens => [
    const HomeScreen(),
    const LibraryScreen(),
    BasketScreen(
      onNavigateToHome: () {
        setState(() {
          _currentIndex = 0;
        });
      },
    ),
  ];

  PreferredSizeWidget? _buildAppBar() {
    final titles = ['Store INSAT', 'Library', 'My Basket'];
    
    if (_navigationMode == 'tab') {
      return null; // TabBar will be handled differently
    }
    
    return AppBar(
      title: Text(titles[_currentIndex]),
      elevation: 0,
      actions: [
        IconButton(
          icon: const Icon(Icons.person_add),
          tooltip: 'Sign Up',
          onPressed: () {
            Navigator.pushNamed(context, '/signup');
          },
        ),
      ],
    );
  }

  Widget _buildDrawer() {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Icon(
                  Icons.menu_book,
                  size: 48,
                  color: colorScheme.onPrimaryContainer,
                ),
                const SizedBox(height: 8),
                Text(
                  'Store INSAT',
                  style: TextStyle(
                    color: colorScheme.onPrimaryContainer,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            selected: _currentIndex == 0,
            onTap: () {
              setState(() => _currentIndex = 0);
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.grid_view),
            title: const Text('Library'),
            selected: _currentIndex == 1,
            onTap: () {
              setState(() => _currentIndex = 1);
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.shopping_basket),
            title: const Text('Basket'),
            selected: _currentIndex == 2,
            onTap: () {
              setState(() => _currentIndex = 2);
              Navigator.pop(context);
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.person_add),
            title: const Text('Sign Up'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/signup');
            },
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profile'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/profile');
            },
          ),
          ListTile(
            leading: const Icon(Icons.format_quote),
            title: const Text('Quotes'),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context, '/quotes');
            },
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              'Navigation Mode',
              style: TextStyle(
                color: Colors.grey[600],
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          RadioListTile<String>(
            title: const Text('Bottom Navigation'),
            value: 'bottom',
            groupValue: _navigationMode,
            onChanged: (value) {
              setState(() => _navigationMode = value!);
              Navigator.pop(context);
            },
          ),
          RadioListTile<String>(
            title: const Text('Tab Navigation'),
            value: 'tab',
            groupValue: _navigationMode,
            onChanged: (value) {
              setState(() => _navigationMode = value!);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_navigationMode == 'tab') {
      return _buildTabNavigation();
    }
    
    return Scaffold(
      appBar: _buildAppBar(),
      drawer: _buildDrawer(),
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: _navigationMode == 'bottom'
          ? NavigationBar(
              selectedIndex: _currentIndex,
              onDestinationSelected: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              destinations: const [
                NavigationDestination(
                  icon: Icon(Icons.home_outlined),
                  selectedIcon: Icon(Icons.home),
                  label: 'Home',
                ),
                NavigationDestination(
                  icon: Icon(Icons.grid_view_outlined),
                  selectedIcon: Icon(Icons.grid_view),
                  label: 'Library',
                ),
                NavigationDestination(
                  icon: Icon(Icons.shopping_basket_outlined),
                  selectedIcon: Icon(Icons.shopping_basket),
                  label: 'Basket',
                ),
              ],
            )
          : null,
    );
  }

  Widget _buildTabNavigation() {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Store INSAT'),
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(Icons.person_add),
              tooltip: 'Sign Up',
              onPressed: () {
                Navigator.pushNamed(context, '/signup');
              },
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(icon: Icon(Icons.home), text: 'Home'),
              Tab(icon: Icon(Icons.grid_view), text: 'Library'),
              Tab(icon: Icon(Icons.shopping_basket), text: 'Basket'),
            ],
          ),
        ),
        drawer: _buildDrawer(),
        body: TabBarView(
          children: [
            const HomeScreen(),
            const LibraryScreen(),
            BasketScreen(
              onNavigateToHome: () {
                setState(() {
                  _currentIndex = 0;
                  _navigationMode = 'bottom';
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
