# Southsea Cinema

A Flutter application for browsing Southsea Cinema films and adding tickets to an order. The app is configured to run on Android only.

## Features

- Loads and displays films from `assets/data/movies.json`.
- Shows each film's title, age rating, poster, description, show time, and ticket price.
- Opens a film details screen with the selected show time and a ticket quantity selector for 0 to 5 tickets.
- Calculates and displays the subtotal for the selected ticket quantity.
- Adds tickets to an in-memory basket.
- Displays basket line items, removes items, and calculates a fixed £4.00 service charge and total due.
- Saves completed bookings to a local SQLite database and displays past bookings.
- Provides an app drawer for Home, My Basket, and My Settings.
- Supports light and dark themes, with dark mode set as the default.

## Screenshots

### Home

![A pic of the menu](images/HomeView.png)

### Film details

![A pic of the film](images/FimDetail.png)

### Basket

![A pic of the basket](images/BasketView.png)

### Settings

![A pic of the setting](images/SettingView.png)

## How to Run

The app checks the platform at startup and only starts on Android. On web or iOS, it displays a message requesting an Android emulator or device instead.

From the project directory, run:

```bash
flutter pub get
flutter devices
flutter run -d <android-device-id>
```

Replace `<android-device-id>` with an Android device or emulator ID shown by `flutter devices`.

## How to Test

From the project directory, run the complete Flutter test suite:

```bash
flutter test
```
