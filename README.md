# Garage Manager

A Flutter app for a garage that sells tyres and parts. The interface is in French and prices are in Algerian dinars. Stock management works with Firebase; the sales, credit and dashboard screens are still prototypes.

## What works today

| Screen | Status |
|---|---|
| Add a product (category, compatible vehicles, prices, minimum stock) | Saved to Firebase |
| Stock list and product details | Live from Firebase |
| Tyre sale, with optional fitting | Form only, not saved |
| Customer credit | Form only, not saved. The list shows sample customers |
| Dashboard with sales, purchases and labour | Sample figures |

## Built with

Flutter, Dart, Firebase Realtime Database and fl_chart.

## Run it

You need the Flutter SDK (Dart 3.7 or later) and a Firebase project with Realtime Database turned on.

```bash
git clone https://github.com/ramisli23/garageApp.git
cd garageApp
flutter pub get
flutter run
```

Firebase is set up for Android only. To use your own project, replace `android/app/google-services.json`.

## Project structure

```text
lib/main.dart       Starts Firebase and opens the home screen
lib/screens/        Stock, sales, credit and dashboard screens
lib/cores/styles/   Colours, fonts, icons and theme
```

## Next steps

- Save sales and credits to Firebase, and lower the stock after each sale.
- Calculate the dashboard from real data.
- Add sign-in.
