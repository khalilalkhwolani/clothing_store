# ShopEase · Flutter clothing store

ShopEase is a mobile shopping demo built with Flutter, GetX and SQLite. Customers can explore clothing, review a cart and follow an order through the app. Separate admin screens manage products and categories.

![ShopEase simulation from the featured catalog through size selection to a two-item shopping cart](docs/previews/shopping-flow.webp)

*UI simulation using the project’s [product photos](assets/images) and sample prices. Explore the [catalog](lib/screens/home_screen.dart), [product options](lib/screens/product_details_screen.dart) and [cart](lib/screens/cart_screen.dart) in Flutter.*

## Follow an order through the code

| Step | Start here | What to look for |
| --- | --- | --- |
| Launch the app | [Entry point](lib/main.dart) | GetX controller registration, theme and splash screen |
| Explore a product | [Product details](lib/screens/product_details_screen.dart) | Product information and the path into the cart |
| Review the basket | [Cart controller](lib/controller/cart_controller.dart) | How the app handles cart items |
| Check out | [Checkout screen](lib/screens/checkout_screen.dart) and [order controller](lib/controller/order_controller.dart) | How the UI hands an order to the application |
| Manage the catalog | [Admin screens](lib/admin) | Category creation and product management |

The [database helper](lib/DB/database_helper.dart) defines tables for users, categories, products, cart items, orders and order items. This local storage model makes the app useful for exploring state and persistence on a single device.

## Run locally

Use a Flutter SDK that ships with Dart 3.7.2 or a compatible newer 3.x release, as required by [pubspec.yaml](pubspec.yaml). Start an Android emulator or connect a test device, then run these commands from the repository root.

```bash
flutter doctor
flutter pub get
flutter devices
flutter run
```

The app starts at the splash screen. With a test product available, add it to the basket and change its quantity. Compare the cart view with the checkout summary before placing a test order.

## Scope

Use sample account and order data. The payment and verification screens demonstrate the interface. A successful screen transition alone does not establish that a payment was processed or a number verified.
