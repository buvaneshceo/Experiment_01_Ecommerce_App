# 🛒 E-Commerce App

A simple **E-Commerce Mobile Application** developed using **Flutter and Dart** as part of a Mobile Application Development laboratory experiment.

The application demonstrates the basic workflow of an online shopping application:

**Product Catalog → Shopping Cart → Checkout → Order Tracking**

---

## 📱 Application Overview

This project is an **offline Flutter demo application**. It does not require a backend, database, or network connection.

The application demonstrates:

* Product catalog display
* Adding products to cart
* Cart quantity management
* Automatic total calculation
* Checkout form
* Form validation
* Payment method selection
* Order placement
* Order status tracking
* Navigation between multiple screens

The experiment is designed around the four core screens specified in the laboratory manual: Product Catalog, Shopping Cart, Checkout, and Order Tracking.

---

## 🎯 Objectives

The main objective of this project is to develop a working E-Commerce mobile application while understanding fundamental Flutter concepts such as:

* Flutter widgets
* MaterialApp
* StatefulWidget and StatelessWidget
* GridView
* ListView
* `setState()`
* Navigation
* Passing data between screens
* Forms
* Form validation

---

## 🛠️ Technologies Used

| Technology | Details                             |
| ---------- | ----------------------------------- |
| Language   | Dart                                |
| Framework  | Flutter                             |
| IDE        | Android Studio / Visual Studio Code |
| Platform   | Android                             |
| Storage    | In-memory data                      |
| Backend    | Not Required                        |
| Database   | Not Required                        |

The original experiment specifies Flutter SDK on the stable channel and Dart bundled with Flutter.

---

## 📂 Project Structure

```text
e_commerce_app/
│
├── android/
├── ios/
├── web/
├── windows/
├── linux/
├── macos/
│
├── lib/
│   │
│   ├── main.dart
│   │
│   ├── models/
│   │   └── product.dart
│   │
│   └── pages/
│       ├── catalog_screen.dart
│       ├── cart_screen.dart
│       ├── checkout_screen.dart
│       └── order_tracking_screen.dart
│
├── test/
├── pubspec.yaml
└── README.md
```

---

## 📄 File Description

### `main.dart`

The entry point of the Flutter application.

It initializes `MaterialApp` and opens the `CatalogScreen`.

```text
main()
   ↓
runApp()
   ↓
ShopApp
   ↓
CatalogScreen
```

---

### `models/product.dart`

Contains the `Product` model.

Each product contains:

```text
Name
Icon
Price
```

Sample products include:

* Wrist Watch
* Backpack
* Headphones
* Running Shoes

The laboratory experiment uses a hard-coded offline product catalog.

---

### `pages/catalog_screen.dart`

Displays products using `GridView.builder`.

Features:

* Product display
* Product price
* Add to Cart button
* Cart item count
* Navigation to Cart

---

### `pages/cart_screen.dart`

Displays selected products.

Features:

* Product quantity
* Increase quantity
* Decrease quantity
* Remove product
* Calculate total
* Proceed to Checkout

The cart uses a `Map<Product, int>` to maintain the product and its quantity.

---

### `pages/checkout_screen.dart`

Collects delivery information.

Fields:

* Full Name
* Delivery Address
* Payment Method

Payment options:

* Cash on Delivery
* UPI
* Card

The form validates the required fields before placing the order.

---

### `pages/order_tracking_screen.dart`

Displays the order progress:

```text
✓ Order Placed
      ↓
● Packed
      ↓
● Shipped
      ↓
● Delivered
```

The experiment simulates the current status as **Packed**.

---

## 🔄 Application Flow

```text
┌──────────────────────┐
│   Product Catalog    │
└──────────┬───────────┘
           │
           │ Add to Cart
           ▼
┌──────────────────────┐
│    Shopping Cart     │
└──────────┬───────────┘
           │
           │ Proceed to Checkout
           ▼
┌──────────────────────┐
│      Checkout        │
└──────────┬───────────┘
           │
           │ Place Order
           ▼
┌──────────────────────┐
│   Order Tracking     │
└──────────────────────┘
```

The expected end-to-end flow in the experiment is Catalog → Add to Cart → Cart → Checkout → Place Order → Order Tracking.

---

## ✨ Features

### 🛍️ Product Catalog

Products are displayed in a two-column grid.

Each product card contains:

* Product icon
* Product name
* Product price
* Add to Cart button

---

### 🛒 Shopping Cart

Users can:

* Add products
* Increase quantity
* Decrease quantity
* Remove products
* View total amount

---

### 💳 Checkout

Users can enter:

* Full name
* Delivery address
* Payment method

The form is validated before the order is placed.

---

### 🚚 Order Tracking

Order status is displayed using four stages:

1. Order Placed
2. Packed
3. Shipped
4. Delivered

---

## 🧠 Flutter Concepts Demonstrated

### StatefulWidget

Used for screens whose UI changes based on user interaction:

```text
CatalogScreen
CartScreen
CheckoutScreen
```

For example, adding an item to the cart changes the cart badge and product quantity.

---

### StatelessWidget

Used where the displayed content does not require local mutable state:

```text
ShopApp
OrderTrackingScreen
```

---

### setState()

Used to update the UI when cart data changes.

```dart
setState(() {
  cart[product] = (cart[product] ?? 0) + 1;
});
```

---

### Navigation

Flutter's `Navigator.push()` is used to move between screens.

```text
Catalog
   ↓
Cart
   ↓
Checkout
   ↓
Order Tracking
```

---

### GridView.builder

Used to display products in a grid.

```dart
GridView.builder(...)
```

---

### ListView.builder

Used to display order-tracking stages vertically.

```dart
ListView.builder(...)
```

---

### Form Validation

The Checkout page uses:

```text
Form
GlobalKey<FormState>
TextFormField
validator
```

The manual explains that the `Form` and validators ensure the order is placed only when required fields are valid.

---

## 🚀 Getting Started

### 1. Clone the Repository

```bash
git clone https://github.com/your-username/e_commerce_app.git
```

### 2. Open the Project

```bash
cd e_commerce_app
```

### 3. Get Flutter Dependencies

```bash
flutter pub get
```

### 4. Check Flutter Setup

```bash
flutter doctor
```

### 5. Run the Application

```bash
flutter run
```

---

## 📱 Testing the Application

Test the application in the following order:

```text
1. Open Product Catalog
2. Add a product to cart
3. Check cart badge
4. Open Shopping Cart
5. Increase/decrease quantity
6. Verify total
7. Tap Proceed to Checkout
8. Enter Full Name
9. Enter Delivery Address
10. Select Payment Method
11. Tap Place Order
12. View Order Tracking
```

---

## 🧪 Experiment Information

**Experiment:** 1
**Application:** E-Commerce App
**Framework:** Flutter
**Language:** Dart
**Application Type:** Offline Demo
**Backend:** Not Required

The laboratory manual identifies this as a single-file offline demo originally, with the data kept in memory and no database or network calls. This implementation separates the same logical components into individual Dart files for better project organization.

---

## 🔮 Future Enhancements

This project can later be extended with:

* User registration and login
* Product search
* Product categories
* Product images
* Product details page
* Wishlist
* Persistent local storage
* Firebase integration
* REST API integration
* Online payment gateway
* Real-time order tracking
* Backend database
* Admin product management

The current experiment intentionally keeps the application offline and in-memory to focus on Flutter fundamentals.

---

## 👨‍💻 Author

**E-Commerce App — Flutter & Dart**

Developed as part of the **Mobile Application Development using Flutter & Dart** laboratory.

---

## 📜 License

This project is created for **educational and laboratory purposes**.
