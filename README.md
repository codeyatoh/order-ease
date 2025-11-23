# OrderEase - Food Ordering App

OrderEase is a modern, responsive food ordering application built with Flutter. It provides a seamless experience for browsing menu items, managing favorites, placing orders, and tracking deliveries.

## 🎯 What Does It Do?

OrderEase allows users to:

- Browse a catalog of food and beverage items
- Search and filter items by category
- Add items to favorites for quick access
- Build a shopping cart and checkout
- Choose between pickup or delivery options
- Manage multiple delivery addresses
- Track order history and status
- View and edit user profile information

## 🛠️ Tech Stack

### Frontend Framework

- **Flutter** - Cross-platform UI framework
- **Dart** - Programming language

### Key Packages

- `google_fonts` - Custom Poppins and Pacifico fonts
- `flutter/material.dart` - Material Design components

### Architecture

- **State Management**: StatefulWidgets with local state
- **Navigation**: Named routes with custom router
- **Responsive Design**: Custom ResponsiveHelper utility
- **Theme**: Custom AppTheme with consistent color palette

## 📁 Folder Structure

```
lib/
├── main.dart                  # App entry point
├── app_router.dart           # Navigation & routing configuration
├── theme/
│   └── app_theme.dart        # App-wide theme & colors
├── models/
│   ├── menu_item.dart        # Menu item data model
│   ├── saved_address.dart    # Address data model
│   └── order.dart            # Order data model
├── screens/                   # Full-page screens
│   ├── home_screen.dart
│   ├── cart_screen.dart
│   ├── checkout_screen.dart
│   ├── favorites_screen.dart
│   ├── order_history_screen.dart
│   ├── order_status_screen.dart
│   ├── profile_screen.dart
│   ├── saved_addresses_screen.dart
│   └── settings_screen.dart
├── widgets/                   # Reusable UI components
│   ├── common/               # Generic widgets
│   │   ├── primary_button.dart
│   │   ├── search_bar.dart
│   │   └── custom_text_field.dart
│   ├── navigation/           # Nav components
│   │   ├── transparent_app_bar.dart
│   │   └── bottom_navbar.dart
│   ├── menu/                 # Menu-related widgets
│   │   ├── menu_item_card.dart
│   │   └── category_chips.dart
│   ├── cart/                 # Cart widgets
│   │   └── cart_item_card.dart
│   └── checkout/             # Checkout widgets
│       ├── delivery_method_selector.dart
│       ├── pickup_location_selector.dart
│       └── saved_address_selector.dart
└── utils/                     # Utilities & helpers
    ├── responsive_helper.dart # Responsive design utility
    ├── sample_data.dart      # Mock data for development
    ├── address_data.dart     # Address mock data
    ├── cart_data.dart        # Cart mock data
    └── order_history_data.dart # Order history data
```

## 🚀 Installation & Setup

### Prerequisites

- **Flutter SDK** (3.0.0 or higher)
- **Dart SDK** (3.0.0 or higher)
- **Chrome** (for web development)
- **Android Studio / Xcode** (for mobile development)

### Step 1: Clone the Repository

```bash
git clone <repository-url>
cd orderease
```

### Step 2: Install Dependencies

```bash
flutter pub get
```

### Step 3: Run the App

#### For Web (Chrome)

```bash
flutter run -d chrome
```

#### For Android

```bash
flutter run -d android
```

#### For iOS (macOS only)

```bash
flutter run -d ios
```

## 🎨 Design System

### Color Palette

- **Primary Brown**: `#8B4513` - Buttons, accents, borders
- **Background Cream**: `#FFFBF5` - Page backgrounds
- **Light Beige**: `#F8F4F0` - Card backgrounds, subtle highlights
- **White**: `#FFFFFF` - Cards, modals
- **Text Black**: `#000000` - Primary text
- **Grey**: `#808080` - Secondary text, placeholders

### Typography

- **Primary Font**: Poppins (sans-serif)
- **Accent Font**: Pacifico (script) - Used for brand name

### Responsive Breakpoints

- **Mobile**: < 600px width
- **Tablet**: 600px - 900px width
- **Desktop**: > 900px width

## 🔧 Development

### Hot Reload

During development, press `R` in the terminal to hot reload changes.

### Hot Restart

Press `Shift + R` for a full restart (required after changing models or routing).

### Analyzing Code

```bash
flutter analyze
```

### Format Code

```bash
flutter format lib/
```

## 📱 Features

### ✅ Implemented

- Responsive design for mobile, tablet, and desktop
- Home screen with menu browsing
- Category filtering and search
- Favorites management
- Shopping cart functionality
- Checkout with delivery/pickup options
- Address management (add, edit, delete, set default)
- Order history with status tracking
- User profile screen
- Custom navigation system

### 🚧 To Be Implemented

- User authentication
- Backend API integration
- Real payment processing
- Push notifications
- Order real-time tracking
- Admin dashboard

## 👤 Mock User Data

**Name**: Algeya Enriquez  
**Email**: algeya.enriquez@gmail.com

## 💰 Currency

All prices are displayed in Philippine Pesos (₱).

## 📝 License

This project is proprietary and confidential.

## 🤝 Contributing

This is a private project. For questions or issues, contact the development team.

---

**Built with ❤️ using Flutter**
