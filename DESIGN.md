# Visual Design Guide

This document describes the visual design and layout of the Book Store app according to Material Design 3 principles.

## Color Palette

### Light Theme
- **Primary**: Deep Purple (from seed color)
- **Secondary**: Generated from primary
- **Surface**: White/Light gray
- **Background**: Light gray
- **Error**: Red

### Dark Theme
- **Primary**: Light purple (adjusted for dark)
- **Secondary**: Generated from primary
- **Surface**: Dark gray
- **Background**: Black/Dark gray
- **Error**: Light red

## Typography Scale

```
Display Large: 57sp / Regular / -0.25 letter spacing
Display Medium: 45sp / Regular / 0 letter spacing
Display Small: 36sp / Regular / 0 letter spacing

Headline Large: 32sp / Regular / 0 letter spacing
Headline Medium: 28sp / Regular / 0 letter spacing
Headline Small: 24sp / Regular / 0 letter spacing

Title Large: 22sp / Bold / 0 letter spacing (Used for book titles)
Title Medium: 16sp / Medium / 0.15 letter spacing (Used for prices)
Title Small: 14sp / Medium / 0.1 letter spacing

Body Large: 16sp / Regular / 0.5 letter spacing (Used for descriptions)
Body Medium: 14sp / Regular / 0.25 letter spacing
Body Small: 12sp / Regular / 0.4 letter spacing

Label Large: 14sp / Medium / 0.1 letter spacing (Used for buttons)
Label Medium: 12sp / Medium / 0.5 letter spacing
Label Small: 11sp / Medium / 0.5 letter spacing
```

## Layout Specifications

### Home Screen (List View)

```
┌─────────────────────────────────────────────┐
│  ☰  Book Store                        🔍   │ AppBar (56dp height)
├─────────────────────────────────────────────┤
│                                             │
│  ┌───────────────────────────────────────┐ │
│  │  ┌────────┐                          │ │ Card
│  │  │        │  The Great Gatsby        │ │ - Margin: 16h, 8v
│  │  │  book  │  $12.99              ▶   │ │ - Padding: 12
│  │  │  image │                          │ │ - Border radius: 12
│  │  │ 80x120 │                          │ │ - Elevation: 4
│  │  └────────┘                          │ │
│  └───────────────────────────────────────┘ │
│                                             │
│  ┌───────────────────────────────────────┐ │
│  │  ┌────────┐                          │ │
│  │  │        │  To Kill a Mockingbird   │ │
│  │  │  book  │  $14.99              ▶   │ │
│  │  │  image │                          │ │
│  │  └────────┘                          │ │
│  └───────────────────────────────────────┘ │
│                                             │
│  [More cards...]                            │
│                                             │
├─────────────────────────────────────────────┤
│    🏠 Home          📚 Library              │ Bottom Nav (80dp)
└─────────────────────────────────────────────┘
```

### Library Screen (Grid View)

```
┌─────────────────────────────────────────────┐
│  ←  Library                                 │ AppBar (56dp height)
├─────────────────────────────────────────────┤
│                                             │
│  ┌──────────────┐    ┌──────────────┐     │
│  │              │    │              │     │ Cards in Grid
│  │              │    │              │     │ - 2 columns
│  │     book     │    │     book     │     │ - Spacing: 12
│  │    image     │    │    image     │     │ - Aspect ratio: 0.65
│  │              │    │              │     │ - Border radius: 12
│  ├──────────────┤    ├──────────────┤     │ - Elevation: 4
│  │ Book Title   │    │ Book Title   │     │
│  │ $12.99       │    │ $14.99       │     │
│  └──────────────┘    └──────────────┘     │
│                                             │
│  ┌──────────────┐    ┌──────────────┐     │
│  │              │    │              │     │
│  │     book     │    │     book     │     │
│  │    image     │    │    image     │     │
│  │              │    │              │     │
│  ├──────────────┤    ├──────────────┤     │
│  │ Book Title   │    │ Book Title   │     │
│  │ $10.99       │    │ $15.99       │     │
│  └──────────────┘    └──────────────┘     │
│                                             │
├─────────────────────────────────────────────┤
│    🏠 Home          📚 Library              │ Bottom Nav (80dp)
└─────────────────────────────────────────────┘
```

### Detail Screen

```
┌─────────────────────────────────────────────┐
│  ←  The Great Gatsby                        │ AppBar (56dp height)
├─────────────────────────────────────────────┤
│                                             │
│              ┌───────────────┐             │
│              │               │             │
│              │               │             │
│              │     Book      │             │ Hero Image
│              │     Cover     │             │ Height: 400dp
│              │     Image     │             │
│              │               │             │
│              │               │             │
│              └───────────────┘             │
│                                             │
├─────────────────────────────────────────────┤
│  Padding: 24                                │
│                                             │
│  The Great Gatsby                           │ Headline Medium
│                                             │
│  ┌─────────┐  ┌──────────────────┐         │
│  │ $12.99  │  │ 📦 10 in stock   │         │ Price & Stock Chips
│  └─────────┘  └──────────────────┘         │
│                                             │
│  Description                                │ Title Large
│                                             │
│  A classic American novel set in the        │
│  Jazz Age, telling the tragic story of      │ Body Large
│  Jay Gatsby and his obsession with          │ Line height: 1.6
│  Daisy Buchanan...                          │
│                                             │
│  ┌─────────────────────────────────────┐   │
│  │  🛒  Purchase Now                   │   │ Elevated Button
│  └─────────────────────────────────────┘   │ Height: 56dp
│                                             │ Border radius: 12
└─────────────────────────────────────────────┘
```

## Spacing System

All spacing values follow an 8dp grid:

- **4dp**: Minimal spacing between related elements
- **8dp**: Small spacing (list padding vertical)
- **12dp**: Medium spacing (card padding, border radius)
- **16dp**: Large spacing (horizontal margins, vertical gaps)
- **24dp**: Extra large spacing (screen padding, section gaps)
- **32dp**: Section separators

## Component Specifications

### Cards
- **Elevation**: 4dp
- **Border Radius**: 12dp
- **Background**: Surface color from theme
- **Ripple Effect**: On tap

### Buttons (Elevated)
- **Height**: 56dp
- **Padding**: 24h, 12v
- **Border Radius**: 12dp
- **Elevation**: 4dp (8dp when pressed)
- **Icon Size**: 24dp
- **Text**: Label Large (14sp, medium weight)

### AppBar
- **Height**: 56dp
- **Elevation**: 0 (uses shadow)
- **Title**: Title Large (22sp)
- **Icon Size**: 24dp
- **Center Title**: true

### Bottom Navigation
- **Height**: 80dp
- **Active Icon**: Filled variant
- **Inactive Icon**: Outlined variant
- **Label**: Label Medium (12sp)
- **Indicator**: Rounded pill shape

### Images
- **List Item**: 80 x 120dp
- **Grid Item**: Fill width, maintain aspect ratio
- **Detail Screen**: 400dp height, contain fit
- **Border Radius**: 8dp (inside cards)

## Interaction States

### Cards
- **Default**: Elevation 4dp
- **Hover**: Elevation 8dp (on web/desktop)
- **Pressed**: Ripple effect, elevation 2dp
- **Disabled**: Opacity 0.38

### Buttons
- **Default**: Full color, elevation 4dp
- **Hover**: Slightly lighter, elevation 6dp
- **Pressed**: Ripple effect, elevation 8dp
- **Disabled**: Grey background, grey text, no shadow
- **Focus**: Outline indicator

## Accessibility

### Touch Targets
- **Minimum Size**: 48 x 48dp
- All interactive elements meet this requirement

### Contrast Ratios
- **Normal Text**: 4.5:1 minimum
- **Large Text**: 3:1 minimum
- **UI Components**: 3:1 minimum

### Text Scaling
- All text uses theme typography
- Scales with system font size settings
- No fixed sizes that prevent scaling

## Animation & Motion

### Page Transitions
- **Duration**: 300ms
- **Curve**: Cubic easing
- **Type**: Slide + fade

### Hero Transitions
- **Duration**: 300ms
- **Element**: Book cover image
- **From**: List/Grid cell
- **To**: Detail screen

### Ripple Effects
- **Duration**: 400ms
- **Color**: Primary color at 12% opacity
- **Origin**: Touch point

### SnackBar
- **Duration**: 4000ms
- **Entry**: Slide up + fade in (150ms)
- **Exit**: Fade out (75ms)
- **Position**: Bottom, floating

## Elevation Scale

```
Level 0: 0dp    - Surfaces at rest
Level 1: 1dp    - Search bars, Cards at rest
Level 2: 3dp    - Buttons at rest
Level 3: 6dp    - FAB at rest
Level 4: 8dp    - Navigation drawer
Level 5: 12dp   - Modal bottom sheets
```

Our app uses:
- **Cards**: Level 2 (4dp) → Level 3 on hover
- **Buttons**: Level 2 (4dp) → Level 3 on press
- **AppBar**: Level 0 with shadow

## Best Practices Applied

✅ **8dp Grid System**: All spacing aligns to 8dp grid
✅ **Touch Targets**: Minimum 48x48dp for all interactive elements
✅ **Color Contrast**: Text meets WCAG AA standards
✅ **Consistent Radius**: 12dp for cards and buttons, 8dp for images
✅ **Typography Scale**: Uses theme typography throughout
✅ **Elevation Hierarchy**: Consistent elevation for component types
✅ **Responsive Layout**: Adapts to different screen sizes
✅ **Dark Mode**: Proper color adaptation
✅ **Motion**: Smooth 300ms transitions
✅ **Feedback**: Visual feedback for all interactions

## Material Design 3 Resources

- [Material Design 3 Guidelines](https://m3.material.io)
- [Understanding Layout](https://m3.material.io/foundations/layout/understanding-layout/overview)
- [Applying Color](https://m3.material.io/styles/color/applying-color)
- [Component Gallery](https://m3.material.io/components)
