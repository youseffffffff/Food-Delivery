# Food Delivery Flutter App

A modern, responsive food delivery application built with Flutter. This app demonstrates multi-tab navigation, product browsing, favorites management, and a clean Material Design interface. It is designed for Android, iOS, Web, macOS, Windows, and Linux platforms.

## Features

- **Multi-tab Navigation:**
  - Home: Browse products in a 2-column grid with banner images
  - Favorites: View and manage your favorite items in a single-column list
  - Account: Minimal user profile section
- **Product Model:**
  - Central `Item` class with immutable updates via `copyWith()`
  - Static `Items` list as the app's data source
- **Favorites Management:**
  - Toggle favorite status from any page
  - State updates propagate across all tabs
- **Material Design & Theming:**
  - Global dark theme with `Colors.deepOrange` as the primary color
  - Custom text styles using the 'OpenSens' font
  - Responsive layout using `MediaQuery`
- **Portrait Orientation Only:**
  - Device orientation is locked to portrait for consistent UX

## Project Structure

```
lib/
  main.dart                # App entry point, theme setup
  Models/
    product_item.dart      # Item model and static Items list
  Pages/
    Home_Page.dart         # Tab navigation hub
    Items_Page.dart        # Product grid view
    Favorites_Page.dart    # Favorites list
    Account_Page.dart      # User profile
    Item_Details.dart      # Product details (if implemented)
  Widgets/
    Grid_View_Item.dart    # Product card widget
    Favorite_Item.dart     # Favorite item widget
  assets/
    fonts/                 # 'OpenSens' font files
    images/                # Product images
```

## Getting Started

### Prerequisites
- [Flutter SDK 3.10+](https://flutter.dev/docs/get-started/install)
- Dart 3.10 or higher

### Installation
1. Clone the repository:
   ```bash
   git clone <repo-url>
   cd fooddelivery
   ```
2. Install dependencies:
   ```bash
   flutter pub get
   ```
3. Run the app:
   ```bash
   flutter run
   ```

### Code Analysis
To check for lint and analysis issues:
```bash
flutter analyze
```

## Adding Products
Add new products to the `Items` list in [lib/Models/product_item.dart](lib/Models/product_item.dart):
```dart
Item(name: "ProductName", price: "X $", url: "lib/assets/images/imgFile.jpg")
```

## Theming & Styling
- All text styles use the theme system:
  ```dart
  style: Theme.of(context).textTheme.displayMedium!.copyWith(color: Colors.black54)
  ```
- Primary color: `Colors.deepOrange`
- Font: 'OpenSens' (ensure font files are in `lib/assets/fonts/`)

## State Management
- No external state management package (no Provider, Bloc, etc.)
- State is managed via the static `Items` list and widget `setState()`
- To toggle favorite:
  ```dart
  Items[index] = Items[index].copyWith(isFavorite: !Items[index].isFavorite);
  setState(() {});
  ```

## Known Limitations
- No backend/API integration (http package included but unused)
- State is in-memory only (not persisted)
- No error handling for image loading
- Minimal account/profile features

## License

This project is licensed under the MIT License.
