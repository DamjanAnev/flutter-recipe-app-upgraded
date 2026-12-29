# Recipe App – Flutter Lab 3

A Flutter application for browsing food categories, discovering recipes using [TheMealDB API](https://www.themealdb.com/api.php), saving favorite meals and receiving recipe reminders.

## Features

- **Browse Categories:** View all available food categories with images and descriptions.
- **Search Categories:** Find categories by name.
- **Browse Meals:** Explore meals within a selected category using a grid layout.
- **Search Meals:** Search for meals by name.
- **Recipe Details:** View recipe images, names, ingredients, measurements, and preparation instructions.
- **YouTube Integration:** Open YouTube recipe videos when available.
- **Random Recipe:** Discover a random recipe using the shuffle button in the AppBar.
- **Favorite Recipes:** Mark recipes as favorites and view them on a separate screen. Favorites are stored locally.
- **Daily Reminder:** Schedule a local notification at 19:00 using the bell button in the AppBar.
- **Push Notifications:** Receive messages sent through Firebase Cloud Messaging on Android.

## Technologies Used

- Flutter
- Dart
- TheMealDB API
- HTTP package
- URL Launcher
- Firebase Core
- Firebase Cloud Messaging
- Flutter Local Notifications
- Shared Preferences
- Timezone

## API Endpoints

| Functionality | Endpoint |
|---|---|
| Categories | `categories.php` |
| Meals by category | `filter.php?c={category}` |
| Search meals | `search.php?s={query}` |
| Recipe details | `lookup.php?i={id}` |
| Random recipe | `random.php` |

## Project Structure

```text
lib/
├── main.dart
├── firebase_options.dart
├── models/
│   ├── categories.dart
│   ├── meal_details.dart
│   └── meal_summary.dart
├── screens/
│   ├── home.dart
│   ├── meals.dart
│   ├── meal_details.dart
│   └── favorites.dart
├── services/
│   ├── api_service.dart
│   ├── favorites_service.dart
│   ├── firebase_messaging_service.dart
│   └── notification_service.dart
└── widgets/
    ├── category_card.dart
    └── meal_card.dart
```

## Getting Started

1. Clone the repository:

   ```bash
   git clone https://github.com/DamjanAnev/flutter-recipe-app-upgraded.git
   ```

2. Navigate to the project directory:

   ```bash
   cd flutter-recipe-app-upgraded
   ```

3. Install dependencies:

   ```bash
   flutter pub get
   ```

4. Run the application on an Android device or emulator:

   ```bash
   flutter run
   ```

## Screenshots

Application screenshots are available in the `screenshots/` directory.

## Author

**Damjan Anev**

Student Index: **223173**

## API Attribution

Recipe data and images are provided by [TheMealDB](https://www.themealdb.com/).