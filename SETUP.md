# Setup Instructions for Book Store App

## Quick Start

### 1. Install Dependencies
Open a terminal in the project directory and run:
```bash
flutter pub get
```

### 2. Add Book Cover Images

The app requires 8 book cover images. You have two options:

#### Option A: Download Real Book Covers
Download book cover images for these titles and save them in the `assets/` folder:

1. **book1.jpg** - The Great Gatsby
2. **book2.jpg** - To Kill a Mockingbird
3. **book3.jpg** - 1984
4. **book4.jpg** - Pride and Prejudice
5. **book5.jpg** - The Catcher in the Rye
6. **book6.jpg** - Harry Potter and the Philosopher's Stone
7. **book7.jpg** - The Hobbit
8. **book8.jpg** - Fahrenheit 451

You can find book cover images from:
- Google Images (search "book name cover")
- Open Library (https://openlibrary.org/)
- Goodreads (https://www.goodreads.com/)

#### Option B: Use Placeholder Images (Temporary)
The app will work without images and show placeholder book icons. This is fine for testing the functionality.

### 3. Run the App

For Android/iOS emulator or connected device:
```bash
flutter run
```

For Chrome (web):
```bash
flutter run -d chrome
```

For Windows:
```bash
flutter run -d windows
```

## Testing the App

### Home Screen
1. Launch the app - you'll see the Home screen with a list of books
2. Scroll through the book list
3. Tap on any book card to see details

### Library Screen
1. Tap the "Library" icon in the bottom navigation
2. View books in a grid layout
3. Tap any book to see details

### Detail Screen
1. From Home or Library, tap a book
2. View full book information
3. Click "Purchase Now" to buy (decrements stock)
4. Stock counter updates in real-time
5. Button becomes disabled when out of stock

### Dark Mode
1. Change your system theme to dark mode
2. The app automatically adapts to dark theme
3. All colors and components remain consistent

## File Structure Created

```
lib/
├── main.dart                 # Main app with navigation and theming
├── models/
│   └── book.dart            # Book data model
├── homescreen.dart          # List view of books
├── homecell.dart            # Reusable list item widget
├── libraryscreen.dart       # Grid view of books
├── librarycell.dart         # Reusable grid item widget
└── detailsscreen.dart       # Book details and purchase

assets/
└── README.md                # Asset instructions
```

## Material Design Features Implemented

### Visual Design
- ✅ Material Design 3 (Material You)
- ✅ Deep Purple color scheme
- ✅ Cards with 12px rounded corners
- ✅ 4dp elevation on cards
- ✅ Consistent spacing (8, 12, 16, 24px)
- ✅ Typography hierarchy
- ✅ Dark mode support

### Interactions
- ✅ Ripple effects on tap
- ✅ Smooth page transitions
- ✅ SnackBar feedback messages
- ✅ Hero animations
- ✅ Disabled button states
- ✅ Visual stock indicators

### Components
- ✅ NavigationBar (bottom navigation)
- ✅ AppBar with actions
- ✅ Cards for content
- ✅ ElevatedButton for actions
- ✅ ListView.builder for lists
- ✅ GridView.builder for grids

## Troubleshooting

### Issue: Images don't show
**Solution**: Ensure images are in `assets/` folder and named correctly (book1.jpg, book2.jpg, etc.)

### Issue: Hot reload doesn't work after adding images
**Solution**: Run `flutter pub get` then restart the app completely

### Issue: App shows errors on startup
**Solution**: Run `flutter clean` then `flutter pub get` then `flutter run`

### Issue: Dark mode doesn't work
**Solution**: Change your system theme settings, then restart the app

## Customization Tips

### Change Theme Color
In `main.dart`, line 17, change the seed color:
```dart
seedColor: Colors.deepPurple,  // Change to Colors.blue, Colors.green, etc.
```

### Modify Stock Amounts
In `detailsscreen.dart`, line 8, change the initial stock:
```dart
return _stock.putIfAbsent(bookName, () => 10);  // Change 10 to any number
```

### Add More Books
In `homescreen.dart`, add more Book objects to the `books` list:
```dart
Book(
  name: 'Your Book Title',
  imageAsset: 'assets/book9.jpg',
  price: 19.99,
  description: 'Your description here...',
),
```

### Change Grid Columns
In `libraryscreen.dart`, line 19, change crossAxisCount:
```dart
crossAxisCount: 2,  // Change to 3 or 4 for more columns
```

## Next Steps

Once the basic app is working, consider adding:
1. Search functionality
2. Filter by price/category
3. Favorites/wishlist
4. Shopping cart
5. User authentication
6. Persistent storage
7. Animations
8. Pull-to-refresh

## Getting Help

- Flutter Documentation: https://docs.flutter.dev
- Material Design 3: https://m3.material.io
- Flutter Widget Catalog: https://docs.flutter.dev/ui/widgets

Happy coding! 🚀
