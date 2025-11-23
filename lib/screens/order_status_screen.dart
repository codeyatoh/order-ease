import 'package:flutter/material.dart';
import '../widgets/navigation/transparent_app_bar.dart';
import '../widgets/navigation/bottom_navbar.dart';
import '../widgets/orders/order_status_stepper.dart';
import '../utils/sample_data.dart';

class OrderStatusScreen extends StatefulWidget {
  const OrderStatusScreen({Key? key}) : super(key: key);

  @override
  State<OrderStatusScreen> createState() => _OrderStatusScreenState();
}

class _OrderStatusScreenState extends State<OrderStatusScreen> {
  OrderStatus _currentStatus = OrderStatus.received;

  final List<OrderStatus> _statusProgression = [
    OrderStatus.received,
    OrderStatus.preparing,
    OrderStatus.ready,
    OrderStatus.completed,
  ];

  final Map<OrderStatus, String> _estimatedTimes = {
    OrderStatus.received: '15-20 mins',
    OrderStatus.preparing: '10-15 mins',
    OrderStatus.ready: 'Ready now!',
    OrderStatus.completed: 'Completed',
  };

  final _orderItems = [
    {'item': menuItems[0], 'quantity': 2},
    {'item': menuItems[4], 'quantity': 1},
  ];

  @override
  void initState() {
    super.initState();
    _simulateStatusProgression();
  }

  void _simulateStatusProgression() {
    const timings = [3000, 5000, 4000];
    final currentIndex = _statusProgression.indexOf(_currentStatus);

    if (currentIndex < _statusProgression.length - 1) {
      Future.delayed(Duration(milliseconds: timings[currentIndex]), () {
        if (mounted) {
          setState(() {
            _currentStatus = _statusProgression[currentIndex + 1];
          });
          _simulateStatusProgression();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusMessage = _currentStatus == OrderStatus.completed
        ? 'Thank you for your order!'
        : _currentStatus == OrderStatus.ready
        ? 'Your order is ready for pickup'
        : 'Estimated time';

    final statusColor = _currentStatus == OrderStatus.completed
        ? const Color(0xFF4CAF50)
        : _currentStatus == OrderStatus.ready
        ? const Color(0xFF2196F3)
        : const Color(0xFF8B4513);

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF5),
      body: Column(
        children: [
          TransparentAppBar(title: 'Order Tracking'),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  // Order Number
                  const Column(
                    children: [
                      Text(
                        'Order Number',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'ORD-12345',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Status Stepper
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(24),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        OrderStatusStepper(currentStatus: _currentStatus),
                        Container(
                          margin: const EdgeInsets.only(top: 24),
                          padding: const EdgeInsets.only(top: 24),
                          decoration: const BoxDecoration(
                            border: Border(
                              top: BorderSide(color: Color(0xFFF0F0F0)),
                            ),
                          ),
                          child: Column(
                            children: [
                              Text(
                                statusMessage,
                                style: const TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                _estimatedTimes[_currentStatus]!,
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.w600,
                                  color: statusColor,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Order Items
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 4),
                        child: Text(
                          'Your Items',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.grey,
                            fontFamily: 'Poppins',
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.05),
                              blurRadius: 10,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          children: _orderItems.asMap().entries.map((entry) {
                            final index = entry.key;
                            final data = entry.value;
                            final item = data['item'] as dynamic;
                            final quantity = data['quantity'] as int;

                            return TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0.0, end: 1.0),
                              duration: Duration(
                                milliseconds: 300 + (index * 100),
                              ),
                              builder: (context, value, child) {
                                return Opacity(
                                  opacity: value,
                                  child: Transform.translate(
                                    offset: Offset(-20 * (1 - value), 0),
                                    child: child,
                                  ),
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  border: index < _orderItems.length - 1
                                      ? const Border(
                                          bottom: BorderSide(
                                            color: Color(0xFFF0F0F0),
                                          ),
                                        )
                                      : null,
                                ),
                                child: Row(
                                  children: [
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: Image.network(
                                        item.image,
                                        width: 64,
                                        height: 64,
                                        fit: BoxFit.cover,
                                        errorBuilder:
                                            (context, error, stackTrace) {
                                              return Container(
                                                width: 64,
                                                height: 64,
                                                color: const Color(0xFFF8F4F0),
                                                child: const Icon(
                                                  Icons.fastfood,
                                                ),
                                              );
                                            },
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            item.name,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w500,
                                              fontFamily: 'Poppins',
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              Text(
                                                'Qty: $quantity',
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  color: Colors.grey,
                                                  fontFamily: 'Poppins',
                                                ),
                                              ),
                                              const Text(
                                                ' • ',
                                                style: TextStyle(
                                                  color: Colors.grey,
                                                ),
                                              ),
                                              Text(
                                                '₱${(item.price * quantity).toStringAsFixed(2)}',
                                                style: const TextStyle(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                  color: Color(0xFF8B4513),
                                                  fontFamily: 'Poppins',
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavbar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) Navigator.of(context).pushNamed('/home');
          if (index == 2) Navigator.of(context).pushNamed('/profile');
        },
      ),
    );
  }
}
