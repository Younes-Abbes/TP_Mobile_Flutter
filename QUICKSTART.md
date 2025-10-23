# 🚀 Quick Start Guide

## Get Running in 3 Steps

### Step 1: Install Dependencies
```bash
flutter pub get
```

### Step 2: Run the App
```bash
flutter run
```

### Step 3: Enjoy! 🎉

---

## 📱 Platform-Specific Commands

### Android Emulator/Device
```bash
flutter run
```

### iOS Simulator (Mac only)
```bash
flutter run
```

### Chrome (Web)
```bash
flutter run -d chrome
```

### Windows Desktop
```bash
flutter run -d windows
```

### Mac Desktop
```bash
flutter run -d macos
```

### Linux Desktop
```bash
flutter run -d linux
```

---

## 🖼️ Adding Book Cover Images (Optional)

The app works without images (shows placeholder icons), but to add real book covers:

1. Create or download 8 book cover images
2. Name them: `book1.jpg`, `book2.jpg`, ..., `book8.jpg`
3. Place them in the `assets/` folder
4. Stop the app and restart it

**Books in order**:
1. The Great Gatsby
2. To Kill a Mockingbird
3. 1984
4. Pride and Prejudice
5. The Catcher in the Rye
6. Harry Potter and the Philosopher's Stone
7. The Hobbit
8. Fahrenheit 451

---

## 🎨 Testing Features

### Home Screen
- See all books in a scrollable list
- Tap any book to view details

### Library Screen
- Tap the "Library" icon at the bottom
- See books in a 2-column grid
- Tap any book to view details

### Detail Screen
- View large book cover
- Read full description
- See current stock level
- Click "Purchase Now" to buy (decrements stock)
- Stock updates in real-time
- Button disables when out of stock

### Dark Mode
- Change your system settings to dark mode
- App automatically switches to dark theme

### Navigation
- Use bottom navigation to switch between Home and Library
- Use back button to return from detail screen

---

## ⚡ Hot Reload

While the app is running, you can edit code and see changes instantly:

1. Make changes to any `.dart` file
2. Save the file
3. Press `r` in the terminal (or click hot reload in your IDE)
4. Changes appear immediately!

---

## 🔧 Troubleshooting

### Issue: "No devices found"
**Solution**: 
- Android: Open Android Studio and start an emulator
- iOS: Open Xcode Simulator (Mac only)
- Web: Run `flutter run -d chrome`
- Desktop: Run `flutter run -d windows` (or mac/linux)

### Issue: Images don't show after adding them
**Solution**: 
```bash
flutter clean
flutter pub get
flutter run
```

### Issue: App shows errors
**Solution**:
```bash
flutter analyze
```
Fix any errors shown, then run again.

---

## 📚 Documentation

- **README.md** - Full project overview
- **SETUP.md** - Detailed setup instructions
- **DESIGN.md** - Visual design specifications
- **TESTING.md** - Complete testing checklist
- **IMPLEMENTATION_SUMMARY.md** - Implementation details

---

## 🎯 What You'll See

### On Launch
- **Home Screen** with a list of 8 books
- Each book shows an image (or placeholder), title, and price
- **Bottom navigation** with Home and Library tabs

### On Navigation
- Smooth transitions between screens
- Stock counts persist across navigation
- Responsive UI that adapts to screen size

### On Interaction
- Ripple effects when tapping cards
- SnackBar notifications after purchase
- Real-time stock updates
- Disabled states when out of stock

---

## ✨ Enjoy Your Book Store App!

The app is ready to run and fully functional. All Material Design 3 principles have been applied, and the code follows Flutter best practices.

**Happy testing!** 📚✨
