import 'package:flutter/material.dart';
import '../widgets/navigation/transparent_app_bar.dart';
import '../widgets/navigation/bottom_navbar.dart';
import '../widgets/cart/cart_item_card.dart';
import '../widgets/common/primary_button.dart';
import '../models/menu_item.dart';
import '../utils/sample_data.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen>
    with SingleTickerProviderStateMixin {
  late List<CartItem> _cartItems;
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize cart with sample items
    _cartItems = [
      CartItem(item: menuItems[0], quantity: 2),
      CartItem(item: menuItems[4], quantity: 1),
    ];

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(begin: const Offset(1, 0), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
        );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  double get _subtotal {
    return _cartItems.fold(
      0,
      (sum, item) => sum + (item.item.price * item.quantity),
    );
  }

  double get _tax => _subtotal * 0.1;
  double get _serviceFee => 1.5;
  double get _total => _subtotal + _tax + _serviceFee;

  void _handleUpdateQuantity(String id, int quantity) {
    setState(() {
      if (quantity <= 0) {
        _cartItems.removeWhere((item) => item.item.id == id);
      } else {
        final index = _cartItems.indexWhere((item) => item.item.id == id);
        if (index != -1) {
          _cartItems[index] = CartItem(
            item: _cartItems[index].item,
            quantity: quantity,
          );
        }
      }
    });
  }

  void _handleRemoveItem(String id) {
    setState(() {
      _cartItems.removeWhere((item) => item.item.id == id);
    });
  }

  void _handleCheckout() {
    Navigator.of(context).pushNamed('/checkout');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF5),
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SlideTransition(
          position: _slideAnimation,
          child: Column(
            children: [
              TransparentAppBar(title: 'My Cart', showBackButton: true),
              Expanded(
                child: _cartItems.isEmpty
                    ? Center(
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0.8, end: 1.0),
                          duration: const Duration(milliseconds: 300),
                          builder: (context, scale, child) {
                            return Transform.scale(scale: scale, child: child);
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                'Your cart is empty',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.grey,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                              const SizedBox(height: 24),
                              PrimaryButton(
                                text: 'Browse Menu',
                                onPressed: () =>
                                    Navigator.of(context).pushNamed('/home'),
                              ),
                            ],
                          ),
                        ),
                      )
                    : Stack(
                        children: [
                          ListView.builder(
                            padding: const EdgeInsets.only(bottom: 200),
                            itemCount: _cartItems.length,
                            itemBuilder: (context, index) {
                              final cartItem = _cartItems[index];
                              return CartItemCard(
                                item: cartItem,
                                onUpdateQuantity: _handleUpdateQuantity,
                                onRemove: _handleRemoveItem,
                              );
                            },
                          ),
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(24),
                                  topRight: Radius.circular(24),
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 10,
                                    offset: const Offset(0, -2),
                                  ),
                                ],
                              ),
                              padding: const EdgeInsets.all(24),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  _buildPriceRow(
                                    'Subtotal',
                                    '₱${_subtotal.toStringAsFixed(2)}',
                                  ),
                                  const SizedBox(height: 8),
                                  _buildPriceRow(
                                    'Tax',
                                    '₱${_tax.toStringAsFixed(2)}',
                                  ),
                                  const SizedBox(height: 8),
                                  _buildPriceRow(
                                    'Service Fee',
                                    '₱${_serviceFee.toStringAsFixed(2)}',
                                  ),
                                  const Divider(height: 24),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        'Total',
                                        style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          fontFamily: 'Poppins',
                                        ),
                                      ),
                                      Text(
                                        '₱${_total.toStringAsFixed(2)}',
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFF8B4513),
                                          fontFamily: 'Poppins',
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 16),
                                  PrimaryButton(
                                    text: 'Proceed to Checkout',
                                    onPressed: _handleCheckout,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavbar(
        currentIndex: 0,
        onTap: (index) {
          if (index == 0) Navigator.of(context).pushNamed('/home');
          if (index == 1) Navigator.of(context).pushNamed('/order-status');
          if (index == 2) Navigator.of(context).pushNamed('/profile');
        },
      ),
    );
  }

  Widget _buildPriceRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
            fontFamily: 'Poppins',
          ),
        ),
        Text(
          value,
          style: const TextStyle(fontSize: 14, fontFamily: 'Poppins'),
        ),
      ],
    );
  }
}
