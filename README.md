# Book Store Application

A Flutter book store application built following Material Design 3 guidelines and best practices.

## Features

### 🏠 Home Screen
- **ListView** displaying books with reusable `HomeCell` widgets
- Each cell shows book cover, title, and price
- Material Design Cards with elevation and rounded corners
- Smooth ripple effect on tap
- Navigation to detailed view
- Search icon in AppBar (placeholder)

### 📚 Library Screen
- **GridView** displaying books in a 2-column grid
- Each cell shows book cover and title using `LibraryCell` widget
- Responsive card layout
- Tap to view book details

### 📖 Details Screen
- Full book information display
- Hero animation for book cover
- Book description
- Real-time stock management
- Purchase functionality with stock tracking
- Material Design 3 snackbars for user feedback
- Disabled button state when out of stock
- Visual stock indicators

### 🎨 Material Design Implementation
- **Material Design 3** (Material You)
- Color scheme based on seed color (Deep Purple)
- Consistent spacing and padding (8, 12, 16, 24px)
- Card elevation: 4
- Rounded corners: 12px radius
- Typography hierarchy using theme text styles
- Elevation and shadows for depth
- Ripple effects on interactive elements

### 🌓 Dark Mode Support
- Automatic theme switching based on system preference
- Separate light and dark themes
- Consistent design language across themes

### 🎯 Navigation
- Bottom Navigation Bar with Material 3 NavigationBar
- Two main sections: Home and Library
- Smooth transitions between screens
- Persistent navigation state

## Project Structure

```
lib/
├── main.dart                 # App entry point with theme configuration
├── models/
│   └── book.dart            # Book model
├── homescreen.dart          # Home screen with ListView
├── homecell.dart            # Reusable list item widget
├── libraryscreen.dart       # Library screen with GridView
├── librarycell.dart         # Reusable grid item widget
└── detailsscreen.dart       # Book details and purchase screen

assets/
└── (book cover images)      # Book cover images
```

## Design Principles Applied

### 1. Material Design Guidelines
- ✅ Cards with proper elevation (4dp)
- ✅ Rounded corners (12px)
- ✅ Consistent spacing (8, 12, 16, 24)
- ✅ Color scheme from seed color
- ✅ Typography hierarchy
- ✅ Interactive feedback (ripples, snackbars)

### 2. Code Organization
- ✅ Separated concerns (models, screens, widgets)
- ✅ Reusable widget components
- ✅ Clear file structure
- ✅ Meaningful naming conventions

### 3. User Experience
- ✅ Smooth navigation
- ✅ Visual feedback for actions
- ✅ Clear information hierarchy
- ✅ Accessible design
- ✅ Error handling (missing images)

### 4. Flutter Best Practices
- ✅ StatelessWidget for static content
- ✅ StatefulWidget for dynamic content
- ✅ const constructors where possible
- ✅ Proper widget composition
- ✅ Theme-based styling
- ✅ IndexedStack for navigation performance

## Stock Management

Global stock management using `StockManager` class:
- Each book starts with 10 items in stock
- Stock decrements on purchase
- Real-time UI updates
- Visual feedback when out of stock
- Button disabled when unavailable

## Material Design 3 Features

### Color System
- Seed color: Deep Purple
- Automatic color scheme generation
- Surface, primary, secondary, tertiary colors
- On-color variants for contrast

### Components Used
- **NavigationBar**: Bottom navigation
- **AppBar**: Top app bar
- **Card**: Content containers
- **ElevatedButton**: Primary actions
- **SnackBar**: Feedback messages
- **Hero**: Shared element transitions

### Typography
- Display: Large titles
- Headline: Section headers
- Title: List items
- Body: Paragraph text
- Label: Button text

## How to Run

1. Ensure Flutter SDK is installed
2. Add book cover images to `assets/` folder (book1.jpg through book8.jpg)
3. Run `flutter pub get` to install dependencies
4. Run `flutter run` to start the application

## Note on Assets

The app uses placeholder images. To get actual book covers:
1. Download or create book cover images
2. Save them in the `assets/` folder as:
   - book1.jpg (The Great Gatsby)
   - book2.jpg (To Kill a Mockingbird)
   - book3.jpg (1984)
   - book4.jpg (Pride and Prejudice)
   - book5.jpg (The Catcher in the Rye)
   - book6.jpg (Harry Potter)
   - book7.jpg (The Hobbit)
   - book8.jpg (Fahrenheit 451)

If images are missing, the app will show placeholder book icons.

## Future Enhancements

Potential improvements following Material Design:
- [ ] Search functionality with filtering
- [ ] Favorites/wishlist feature
- [ ] Shopping cart
- [ ] Categories/genres
- [ ] User reviews and ratings
- [ ] Pull-to-refresh
- [ ] Animations and transitions
- [ ] Persistent storage
- [ ] Theme color customization
- [ ] Accessibility improvements
- [ ] Localization support

## Material Design Resources

- [Material Design 3](https://m3.material.io)
- [Flutter Material Components](https://docs.flutter.dev/ui/widgets/material)
- [Color System](https://m3.material.io/styles/color/overview)
- [Typography](https://m3.material.io/styles/typography/overview)
