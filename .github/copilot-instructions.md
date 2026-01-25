# Copilot Instructions for Food Delivery Flutter App

## Project Overview
A Flutter food delivery application with multi-tab navigation. The app features a product browsing interface with favorites management, user account section, and a clean Material Design interface.

**Stack:** Flutter (Dart 3.10+), Material Design, local state management
**Key Dependencies:** http (1.2.0) for potential API calls

## Architecture

### Navigation & Pages Structure
The app uses stateful navigation via `HomePage` with tab-based routing:
- **ItemsPage**: Displays products in a 2-column grid with banner image
- **FavoritePage**: Filters and displays favorited items in a 1-column list
- **AccountPage**: User profile section (minimal implementation)

**Key File:** [lib/Pages/Home_Page.dart](lib/Pages/Home_Page.dart) manages tab switching via `BottomNavigationBar`

### Data Model
- **Item** class in [lib/Models/product_item.dart](lib/Models/product_item.dart): Core product model with `copyWith()` for immutable updates
- Static `Items` list serves as the app's data source
- State mutation happens directly on `Items` list via widget's `setState()` calls

### Widget Layer
- **gridViewItem** ([lib/Widgets/Grid_View_Item.dart](lib/Widgets/Grid_View_Item.dart)): Individual product card with favorite toggle. Updates root `Items` list directly.
- **FavoriteItem** ([lib/Widgets/Favorite_Item.dart](lib/Widgets/Favorite_Item.dart)): Favorited product display
- Widgets use `MediaQuery` for responsive sizing (size.width, size.height multipliers)

## Critical Patterns & Conventions

### State Management
- **No state management package** (no Provider, Bloc, GetX). State lives in `Items` list and widget `setState()`.
- Favorites toggle: `Items[index] = Items[index].copyWith(isFavorite: !Items[index].isFavorite)`
- Changes in one widget must update the global `Items` list for consistency across tabs

### Theming
- **Theme defined globally** in [lib/main.dart](lib/main.dart) (lines 20-60)
- Primary color: `Colors.deepOrange` for text and accents
- Dark theme with `colorScheme.brightness: Brightness.dark`
- Custom text styles: `displayLarge` (25px), `displayMedium` (20px) using 'OpenSens' font family
- Always apply theme styles via `Theme.of(context).textTheme.*`

### Naming Conventions
- **Folder names** capitalized: `Pages`, `Models`, `Widgets`
- **Class names** mixed case (`HomePage`, `ItemsPage`, `gridViewItem`)
- Note: Widget class names are inconsistent (`gridViewItem` should follow PascalCase)

### Responsive Design
- Uses `MediaQuery` exclusively for sizing: `MediaQuery.of(context).size.width/height`
- Font sizes, padding, margins calculated as percentages (e.g., `size.width * 0.05`)
- Device orientation locked to portrait (see [lib/main.dart](lib/main.dart#L7-L9))

## Build & Development

### Running the App
```bash
flutter pub get
flutter run
```

### Code Analysis
```bash
flutter analyze
```

### Linting
- Follows `package:flutter_lints/flutter.yaml` (recommended Flutter lint rules)
- Override specific rules in [analysis_options.yaml](analysis_options.yaml) if needed

### Device Support
- Configured for Android, iOS, Web, macOS, Windows, Linux (Flutter standard platforms)
- Portrait orientation only (enforced in `main()`)

## Common Tasks

### Adding a New Page
1. Create new stateful widget in `lib/Pages/` (e.g., `New_Page.dart`)
2. Add to `pages` list in `Home_Page.dart`
3. Add navigation item in `BottomNavigationBar`

### Adding a Product
Insert into `Items` list in [lib/Models/product_item.dart](lib/Models/product_item.dart):
```dart
Item(name: "ProductName", price: "X \$", url: "lib/assets/images/imgFile.jpg")
```

### Styling Text
Always use theme system:
```dart
style: Theme.of(context).textTheme.displayMedium!.copyWith(color: Colors.black54)
```

### State Updates Across Widgets
Changes to `Items` list automatically reflect in all tabs (via `setState()` propagation). For favorites toggle, update the global list before calling `setState()`.

## Known Limitations & Future Considerations

- **No backend integration** yet (http package added but unused)
- **State persists in memory only** — data lost on app restart
- **No error handling** for image loading or future API calls
- Lacks form validation patterns for account/checkout flows
- Font assets ('OpenSens') must be present in `lib/assets/fonts/`

## Key Files Quick Reference
- App entry & theme: [lib/main.dart](lib/main.dart)
- Navigation hub: [lib/Pages/Home_Page.dart](lib/Pages/Home_Page.dart)
- Product model: [lib/Models/product_item.dart](lib/Models/product_item.dart)
- Product grid: [lib/Widgets/Grid_View_Item.dart](lib/Widgets/Grid_View_Item.dart)
- Item list page: [lib/Pages/Items_Page.dart](lib/Pages/Items_Page.dart)
- Favorites page: [lib/Pages/Favorites_Page.dart](lib/Pages/Favorites_Page.dart)
