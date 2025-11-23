# OrderEase System Overview

This document explains how the OrderEase frontend application works, including folder organization, screen connections, and the overall system flow.

## 🏗️ Architecture Overview

OrderEase follows a **widget-based architecture** using Flutter's component system. The app is organized into:

- **Screens** (full pages)
- **Widgets** (reusable components)
- **Models** (data structures)
- **Utils** (helper functions and mock data)

## 📂 Main Folders Explained

### `/lib/models/`

Contains data structures that represent the app's entities.

- **`menu_item.dart`** - Represents a food/beverage product

  - Properties: id, name, description, price, image, category, isFavorite
  - Used throughout the app for displaying menu items

- **`saved_address.dart`** - Represents a delivery address

  - Properties: id, label, name, phone, street, barangay, city, province, postalCode, isDefault
  - Contains `copyWith()` method for easy updates

- **`order.dart`** - Represents a customer order
  - Contains order details, items, status, delivery info
  - Used in order history and tracking

### `/lib/screens/`

Full-page screens that users navigate between.

**Main Screens:**

- **`home_screen.dart`** - Landing page with menu grid, search, categories
- **`favorites_screen.dart`** - Shows favorited items
- **`cart_screen.dart`** - Shopping cart with item list and totals
- **`checkout_screen.dart`** - Payment and delivery/pickup selection
- **`order_status_screen.dart`** - Track active orders
- **`order_history_screen.dart`** - View past orders
- **`profile_screen.dart`** - User account management
- **`saved_addresses_screen.dart`** - Manage delivery addresses
- **`settings_screen.dart`** - App settings

### `/lib/widgets/`

Reusable components used across multiple screens.

#### `/widgets/common/`

Generic, reusable widgets:

- **`primary_button.dart`** - Styled button component with loading state
- **`search_bar.dart`** - Search input with icon
- **`custom_text_field.dart`** - Styled form input

#### `/widgets/navigation/`

Navigation components:

- **`transparent_app_bar.dart`** - Custom app bar with back button and cart icon
- **`bottom_navbar.dart`** - Bottom navigation bar (3 tabs: Home, Orders, Profile)

#### `/widgets/menu/`

Menu display components:

- **`menu_item_card.dart`** - Card showing menu item with image, price, favorite button
- **`category_chips.dart`** - Horizontal scrollable category filter chips

#### `/widgets/cart/`

Shopping cart components:

- **`cart_item_card.dart`** - Cart item with quantity controls

#### `/widgets/checkout/`

Checkout-specific components:

- **`delivery_method_selector.dart`** - Toggle between Pickup and Delivery
- **`pickup_location_selector.dart`** - Choose pickup location
- **`saved_address_selector.dart`** - Select delivery address

### `/lib/utils/`

Utility files and helpers.

- **`responsive_helper.dart`** - Core responsive design system

  - `ResponsiveHelper` class - Provides responsive values based on screen size
  - `ResponsiveExtension` on BuildContext - Adds `context.r` shortcut
  - `ResponsiveBuilder` widget - Wraps content with responsive context
  - Breakpoints: Mobile (<600px), Tablet (600-900px), Desktop (>900px)

- **`sample_data.dart`** - Mock menu items and categories
- **`address_data.dart`** - Mock saved addresses
- **`cart_data.dart`** - Mock cart items
- **`order_history_data.dart`** - Mock order history

### `/lib/theme/`

App-wide styling and theming.

- **`app_theme.dart`** - Defines color palette, theme data
  - Primary color: `#8B4513` (brown)
  - Background: `#FFFBF5` (cream)
  - Uses Poppins font family

### Root Files

- **`main.dart`** - App entry point, sets up MaterialApp
- **`app_router.dart`** - Routing configuration, defines all app routes

## 🔄 System Flow

### 1. App Launch Flow

```
main.dart
  └─> Initializes MaterialApp
      └─> Sets up AppRouter
          └─> Loads HomeScreen (initial route: '/')
```

### 2. Navigation Flow

**Bottom Navigation Bar** (appears on main screens):

```
Home Screen (index 0) ←→ Order Status Screen (index 1) ←→ Profile Screen (index 2)
```

**Screen-to-Screen Flow**:

```
HomeScreen
  ├─> MenuItemCard clicked → (Future: Item Detail Screen)
  ├─> Cart icon → CartScreen
  ├─> Favorites button → FavoritesScreen
  └─> Category filter → Filters items on same screen

CartScreen
  ├─> Checkout button → CheckoutScreen
  └─> Back button → Previous screen

CheckoutScreen
  ├─> Place Order button → OrderStatusScreen
  ├─> Add Address → SavedAddressesScreen
  └─> Back button → CartScreen

ProfileScreen
  ├─> Favorites → FavoritesScreen
  ├─> Order History → OrderHistoryScreen
  ├─> Saved Addresses → SavedAddressesScreen
  ├─> Settings → SettingsScreen
  └─> Logout → (Future: Login Screen)
```

### 3. Component Connection Flow

#### Example: Home Screen Menu Display

```
HomeScreen
  └─> Fetches `menuItems` from sample_data.dart
      └─> Filters by category and search query
          └─> Maps to List<MenuItemCard>
              └─> Each MenuItemCard
                  ├─> Displays item image, name, price
                  ├─> onAddToCart() → Updates cart count
                  ├─> onToggleFavorite() → Updates favorite state
                  └─> onClick() → Navigate to item detail (Future)
```

#### Example: Checkout Flow

```
CheckoutScreen
  ├─> DeliveryMethodSelector
  │     └─> User selects Pickup or Delivery
  │         └─> Shows PickupLocationSelector or SavedAddressSelector
  ├─> SavedAddressSelector
  │     ├─> Displays saved addresses from address_data.dart
  │     └─> "Add New" button → SavedAddressesScreen
  └─> Place Order button
        └─> Creates order object
            └─> Navigates to OrderHistoryScreen
```

## 🎯 State Management

Currently uses **StatefulWidget local state**:

- Each screen manages its own state using `setState()`
- State is lost when navigating away (temporary state)
- Mock data persists within the app's runtime

**Example: Cart Count**

```dart
// In HomeScreen:
int _cartCount = 0;

void _handleAddToCart(MenuItem item) {
  setState(() {
    _cartCount++;  // Updates cart icon badge
  });
}
```

**Future Improvement**: Implement Provider, Riverpod, or BLoC for global state management.

## 🔌 Data Flow

### Current (Mock Data)

```
utils/sample_data.dart
  └─> List<MenuItem> menuItems
      └─> Imported by screens
          └─> Displayed in UI
```

### Future (API Integration)

```
API Service
  └─> HTTP Request
      └─> JSON Response
          └─> Parsed to Model
              └─> Updated in State Manager
                  └─> UI rebuilds with new data
```

## 📱 Responsive Design System

The app uses a custom responsive design system via `ResponsiveHelper`:

### How It Works

**1. ResponsiveBuilder Widget** wraps content:

```dart
ResponsiveBuilder(
  builder: (context, constraints) {
    final r = context.r;  // Access responsive helper
    return Container(
      padding: EdgeInsets.all(r.padding),  // Responsive padding
      child: Text('Hello', style: TextStyle(fontSize: r.body)),
    );
  },
)
```

**2. Extension Methods**:

- `context.r` - Access ResponsiveHelper instance
- `context.isMobile` - Check if screen is mobile size
- `context.wp(10)` - Get 10% of screen width

**3. Responsive Values**:

```dart
// Changes based on screen size
r.responsiveValue(
  mobile: 12.0,
  tablet: 14.0,
  desktop: 16.0,
)
```

### Grid Layout Example

```dart
GridView.builder(
  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    crossAxisCount: r.gridColumns,  // 2 (mobile), 3 (tablet), 4 (desktop)
    childAspectRatio: r.responsiveValue(
      mobile: 0.65,
      tablet: 0.68,
      desktop: 0.72,
    ),
  ),
)
```

## 🚀 Adding a New Screen

**Steps**:

1. **Create Screen File**:

   ```dart
   // lib/screens/new_screen.dart
   class NewScreen extends StatefulWidget {
     @override
     State<NewScreen> createState() => _NewScreenState();
   }

   class _NewScreenState extends State<NewScreen> {
     @override
     Widget build(BuildContext context) {
       return Scaffold(
         appBar: TransparentAppBar(title: 'New Screen'),
         body: // Your content here
       );
     }
   }
   ```

2. **Add Route** in `app_router.dart`:

   ```dart
   case '/new-screen':
     return MaterialPageRoute(
       builder: (context) => const NewScreen(),
     );
   ```

3. **Navigate** from another screen:
   ```dart
   Navigator.of(context).pushNamed('/new-screen');
   ```

## 🔧 Adding a New Widget

1. Create widget file in appropriate `/widgets/` subfolder
2. Make it reusable with required parameters
3. Import and use in screens

**Example**:

```dart
// lib/widgets/common/custom_card.dart
class CustomCard extends StatelessWidget {
  final String title;
  final Widget child;

  const CustomCard({required this.title, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(title),
          child,
        ],
      ),
    );
  }
}
```

## 🐛 Common Issues & Solutions

### Hot Reload Not Working

**Solution**: Press `Shift + R` for hot restart instead of `R`.

### Extension Method Not Found

**Problem**: `context.r` shows error after hot reload.
**Solution**: Perform a full restart (`Shift + R`) as extensions need full rebuild.

### Overflow Errors

**Problem**: Content doesn't fit on screen.
**Solution**:

- Wrap in `SingleChildScrollView`
- Use `Flexible` or `Expanded` for dynamic sizing
- Lower `childAspectRatio` in GridView

### Navigation Not Working

**Problem**: `pushNamed()` doesn't navigate.
**Solution**: Check route is defined in `app_router.dart` and path matches exactly.

## 📞 Key Takeaways

- **Screens** = Full pages users see
- **Widgets** = Reusable components
- **Utils** = Helper code and mock data
- **Models** = Data structures
- **State** = Currently local, will move to global state management
- **Navigation** = Named routes via `app_router.dart`
- **Responsive** = Use `context.r` and `ResponsiveBuilder`
- **Mock Data** = Replace with API calls in production

---

**For new developers**: Start by exploring `home_screen.dart` to understand the basic structure, then move to widgets to see how components are built.
