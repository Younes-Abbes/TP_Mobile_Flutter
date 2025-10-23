# Testing Checklist

Use this checklist to verify all features are working correctly.

## ✅ Pre-Flight Checks

- [ ] Run `flutter pub get` successfully
- [ ] Project builds without errors
- [ ] No analyzer warnings (or only minor ones)
- [ ] Assets directory exists with README

## ✅ Home Screen Tests

### Navigation
- [ ] App launches and shows Home Screen
- [ ] AppBar displays "Book Store" title
- [ ] Search icon appears in AppBar
- [ ] Bottom navigation shows 2 items: Home and Library

### Book List
- [ ] ListView displays all 8 books
- [ ] Books are in Cards with proper styling
- [ ] Each card shows:
  - [ ] Book image (or placeholder icon if no image)
  - [ ] Book title (max 2 lines with ellipsis)
  - [ ] Price formatted as $XX.XX
  - [ ] Arrow icon on right
- [ ] Cards have proper spacing (16px horizontal, 8px vertical)
- [ ] Cards have rounded corners (12px radius)
- [ ] Cards have elevation/shadow
- [ ] List scrolls smoothly

### Interactions
- [ ] Tapping a card shows ripple effect
- [ ] Tapping a card navigates to detail screen
- [ ] Tapping search icon shows "coming soon" snackbar
- [ ] Tapping back from details returns to same scroll position

## ✅ Library Screen Tests

### Navigation
- [ ] Tapping Library in bottom nav switches screens
- [ ] AppBar displays "Library" title
- [ ] Bottom navigation highlights Library icon

### Book Grid
- [ ] GridView displays all 8 books in 2 columns
- [ ] Each grid cell shows:
  - [ ] Book image filling top area
  - [ ] Book title below (max 2 lines)
  - [ ] Price
- [ ] Grid has proper spacing (12px between items)
- [ ] Cards have rounded corners (12px radius)
- [ ] Cards have elevation/shadow
- [ ] Grid scrolls smoothly
- [ ] Grid maintains proper aspect ratio

### Interactions
- [ ] Tapping a cell shows ripple effect
- [ ] Tapping a cell navigates to detail screen
- [ ] Switching between Home and Library maintains state

## ✅ Detail Screen Tests

### Display
- [ ] AppBar shows book title
- [ ] Back button appears in AppBar
- [ ] Book image displays large (400dp height)
- [ ] Hero animation plays when transitioning from list/grid
- [ ] Book title displays below image (Headline style)
- [ ] Price displays in a colored chip/container
- [ ] Stock count displays in a separate chip
- [ ] Stock chip is green when items available
- [ ] "Description" section header appears
- [ ] Full book description displays with proper spacing
- [ ] Purchase button appears at bottom

### Purchase Functionality
- [ ] Initial stock shows "10 in stock"
- [ ] Purchase button is enabled (not greyed out)
- [ ] Purchase button shows shopping cart icon
- [ ] Tapping purchase button:
  - [ ] Shows success snackbar
  - [ ] Decrements stock count by 1
  - [ ] Updates button text
  - [ ] Stock chip updates
- [ ] After 10 purchases:
  - [ ] Stock shows "Out of stock"
  - [ ] Stock chip turns red
  - [ ] Purchase button becomes disabled
  - [ ] Button shows "Out of Stock" text
  - [ ] Tapping disabled button does nothing

### Interactions
- [ ] Screen scrolls smoothly
- [ ] Back button returns to previous screen
- [ ] Stock persists across navigation (test by going back and forward)
- [ ] Different books have independent stock counts

## ✅ Navigation Tests

### Bottom Navigation
- [ ] Home icon is filled when on Home screen
- [ ] Library icon is filled when on Library screen
- [ ] Switching screens is smooth
- [ ] Screens remember scroll position
- [ ] No flicker or rebuild issues

### Page Navigation
- [ ] Navigation to detail screen is smooth
- [ ] Back navigation works correctly
- [ ] System back button works (Android)
- [ ] Navigation maintains proper stack

## ✅ Theme Tests

### Light Theme
- [ ] Light theme shows by default (or matches system)
- [ ] Colors are vibrant and visible
- [ ] Text is readable (good contrast)
- [ ] Cards stand out from background
- [ ] Buttons use primary color
- [ ] Icons are visible

### Dark Theme
- [ ] Switching system to dark mode changes app theme
- [ ] Dark theme uses dark surfaces
- [ ] Text remains readable
- [ ] Colors adjust appropriately
- [ ] Cards visible against dark background
- [ ] No white flashes

### Color Scheme
- [ ] Primary color is deep purple (or custom if changed)
- [ ] Secondary colors complement primary
- [ ] Error states use red
- [ ] Success states use green
- [ ] Disabled states use grey

## ✅ Material Design Tests

### Cards
- [ ] All cards have 12px rounded corners
- [ ] All cards have elevation (shadow visible)
- [ ] Cards have proper content padding
- [ ] Cards show ripple on tap

### Typography
- [ ] Titles use proper bold weight
- [ ] Body text is readable size
- [ ] Price text is emphasized
- [ ] Hierarchy is clear (titles > subtitles > body)

### Spacing
- [ ] Consistent spacing throughout app
- [ ] No cramped areas
- [ ] No excessive empty space
- [ ] Elements align properly

### Interactions
- [ ] All tappable areas respond to touch
- [ ] Ripple effects work
- [ ] SnackBars appear and dismiss
- [ ] Animations are smooth (not janky)
- [ ] No lag or stuttering

## ✅ Error Handling Tests

### Missing Images
- [ ] App works without images in assets folder
- [ ] Placeholder book icons show instead
- [ ] Icons are appropriately styled
- [ ] No error messages appear
- [ ] Navigation still works

### Edge Cases
- [ ] Rapid tapping doesn't break anything
- [ ] Multiple purchases work correctly
- [ ] Switching screens during animations works
- [ ] Rotating device maintains state (mobile)

## ✅ Accessibility Tests

### Touch Targets
- [ ] All buttons are easy to tap (min 48x48dp)
- [ ] Bottom nav items are tappable
- [ ] Cards are fully tappable
- [ ] No tiny tap targets

### Contrast
- [ ] Text is readable on all backgrounds
- [ ] Icons are visible
- [ ] Disabled states are distinguishable
- [ ] Colors work for colorblind users

### Text Scaling
- [ ] Text grows with system font size
- [ ] Layout doesn't break with large text
- [ ] All text remains visible

## ✅ Performance Tests

### Smoothness
- [ ] Scrolling is smooth at 60fps
- [ ] Animations don't stutter
- [ ] No lag when tapping buttons
- [ ] Screen transitions are instant

### Memory
- [ ] App doesn't slow down over time
- [ ] No memory leaks visible
- [ ] Images load efficiently

## 🎯 Bonus Features to Verify

If you implemented optional features:

- [ ] Search functionality works
- [ ] Filters work correctly
- [ ] Favorites can be added/removed
- [ ] Shopping cart tracks items
- [ ] Custom animations play
- [ ] Additional screens work

## 📊 Testing Results

### Device Tested On
- **Platform**: _________________ (Android/iOS/Web/Windows/Mac/Linux)
- **Device**: ___________________ (Model name or "Emulator")
- **Screen Size**: _____________ (Small/Medium/Large)
- **Flutter Version**: _________ (Run `flutter --version`)

### Issues Found
List any bugs or problems discovered:

1. _________________________________
2. _________________________________
3. _________________________________

### Overall Assessment
- [ ] All core features working
- [ ] UI matches Material Design guidelines
- [ ] No critical bugs
- [ ] Ready for submission

## 🔧 Common Issues & Solutions

### Issue: Hot reload doesn't work
**Solution**: Run `flutter pub get` then restart app with hot restart (not hot reload)

### Issue: Images still not showing after adding them
**Solution**: Stop app completely, run `flutter clean`, `flutter pub get`, then `flutter run`

### Issue: Colors look wrong
**Solution**: Check if you're in dark mode vs light mode

### Issue: App crashes on startup
**Solution**: Check analyzer output with `flutter analyze` and fix any errors

### Issue: Stock doesn't persist
**Solution**: This is expected - stock resets when app restarts (no persistent storage)

### Issue: Performance is slow
**Solution**: Test in release mode: `flutter run --release`

## 📝 Notes

Add any additional testing notes here:

______________________________________
______________________________________
______________________________________

---

**Testing completed by**: _________________ **Date**: _______
