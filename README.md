# Travel App

A cross-platform mobile app built with **Flutter & Dart** for the *Cross-Platform Mobile Application Development* course at Narxoz University.

The app combines a travel feed, an online shop with a cart and checkout, personal notes, and a geotagged photo diary.

## Features

- **Login & Register.** Create an account, then log in with it. The session is remembered after the app restarts.
- **Explore feed.** Travel places in list or grid view, with pull-to-refresh and swipe-to-delete with undo.
- **Favorites.** Bookmark places and see them on a separate tab.
- **Shop.** Products loaded from a REST API, with loading, error and retry states.
- **Product details.** A Hero animation and a PageView photo carousel.
- **Cart.** Add or remove items, see the total, clear the cart, and go to checkout. The cart badge updates live on every screen.
- **Checkout.** A card form with validation and a demo payment. No real money is charged.
- **Notes.** A to-do list and a display name, saved on the device.
- **Dark / Light theme.** Saved on the device and loaded before the app starts.
- **Photo Diary.** Take a photo or pick one from the gallery, get the GPS location, and save entries with a caption.

## Tech Stack

| Area | Package |
|---|---|
| Navigation | `go_router` |
| State management | `flutter_bloc` (Cubit + Bloc), `equatable` |
| Networking | `http` ([fakestoreapi.com](https://fakestoreapi.com/products)) |
| Local storage | `shared_preferences` + `jsonEncode` / `jsonDecode` |
| Camera & gallery | `image_picker` |
| GPS | `geolocator` |
| App icon | `flutter_launcher_icons` |

## Project Structure

```
lib/project/
├── main.dart          # app start: theme, saved user, routes, BlocProviders
├── bloc/
│   ├── auth/          # AuthCubit + AuthState (login / logout)
│   └── cart/          # CartBloc + CartEvent + CartState
├── models/            # Product, Place, UserData, NoteItem, DiaryEntry, settings keys
├── screens/           # all app screens
├── services/          # ProductService (REST API calls)
└── widgets/           # reusable UI parts (cards, list tiles, badges)
```

## Screens

| Route | Screen |
|---|---|
| `/login` | Login |
| `/register` | Register |
| `/` | Root screen with bottom tabs: Feed, Favorites, Shop, Notes, Profile |
| `/shop` | Root screen opened on the Shop tab |
| `/place/:id` | Place details |
| `/cart` | Cart |
| `/checkout` | Checkout |
| `/diary` | Photo Diary |

## How to Run

Requirements: the Flutter SDK (stable channel) and an Android device, an emulator or Chrome.

```bash
git clone https://github.com/aidosonalbayev-arch/ios-development.git
cd ios-development
flutter pub get
flutter run -t lib/project/main.dart
```

> The entry point is `lib/project/main.dart`, so always pass `-t lib/project/main.dart`.

On first launch, tap **"Don't have an account? Register"**, fill in the form, and you are logged in.

## Permissions

The Photo Diary needs these permissions:

- **Android** (`AndroidManifest.xml`): `CAMERA`, `ACCESS_FINE_LOCATION`, `ACCESS_COARSE_LOCATION`, `READ_MEDIA_IMAGES`
- **iOS** (`Info.plist`): `NSCameraUsageDescription`, `NSPhotoLibraryUsageDescription`, `NSLocationWhenInUseUsageDescription`

If GPS is turned off or a permission is denied, the app shows a message with a button that opens Settings.

## Data Storage

All data is stored **locally on the device** with SharedPreferences:

| Key | What is saved |
|---|---|
| `app_theme_dark_mode` | Dark mode on or off |
| `saved_notes`, `user_display_name` | Notes and display name |
| `saved_user`, `is_logged_in` | Registered account and login status |
| `photo_diary` | Photo diary entries |

The cart is kept in memory (CartBloc) and is cleared when the app is closed.

## Author

Aidos Onalbayev, Narxoz University, School of Digital Technologies
