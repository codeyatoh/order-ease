import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/home_screen.dart';
import 'screens/item_details_screen.dart';
import 'screens/cart_screen.dart';
import 'screens/checkout_screen.dart';
import 'screens/favorites_screen.dart';
import 'screens/order_status_screen.dart';
import 'screens/order_history_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/saved_addresses_screen.dart';
import 'screens/settings_screen.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => const SplashScreen());

      case '/login':
        return MaterialPageRoute(builder: (_) => const LoginScreen());

      case '/signup':
        return MaterialPageRoute(builder: (_) => const SignupScreen());

      case '/home':
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      case '/cart':
        return MaterialPageRoute(builder: (_) => const CartScreen());

      case '/checkout':
        return MaterialPageRoute(builder: (_) => const CheckoutScreen());

      case '/favorites':
        return MaterialPageRoute(builder: (_) => const FavoritesScreen());

      case '/orders':
        return MaterialPageRoute(builder: (_) => const OrderHistoryScreen());

      case '/order-status':
        return MaterialPageRoute(builder: (_) => const OrderStatusScreen());

      case '/profile':
        return MaterialPageRoute(builder: (_) => const ProfileScreen());

      case '/addresses':
        return MaterialPageRoute(builder: (_) => const SavedAddressesScreen());

      case '/settings':
        return MaterialPageRoute(builder: (_) => const SettingsScreen());

      default:
        // Handle dynamic routes like /item/:id
        if (settings.name?.startsWith('/item/') ?? false) {
          final itemId = settings.name!.substring(6); // Remove '/item/' prefix
          return MaterialPageRoute(
            builder: (_) => ItemDetailsScreen(itemId: itemId),
          );
        }

        // 404 - Route not found
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            appBar: AppBar(title: const Text('Error')),
            body: const Center(child: Text('Page not found')),
          ),
        );
    }
  }

  // Helper method to navigate with named routes
  static void navigateTo(BuildContext context, String routeName) {
    Navigator.pushNamed(context, routeName);
  }

  // Helper method to replace current route
  static void navigateAndReplace(BuildContext context, String routeName) {
    Navigator.pushReplacementNamed(context, routeName);
  }

  // Helper method to pop until a specific route
  static void popUntil(BuildContext context, String routeName) {
    Navigator.popUntil(context, ModalRoute.withName(routeName));
  }

  // Helper method to clear stack and navigate to route
  static void navigateAndClearStack(BuildContext context, String routeName) {
    Navigator.pushNamedAndRemoveUntil(context, routeName, (route) => false);
  }
}
