import '../../models/menu_item.dart';
import '../utils/sample_data.dart';

enum OrderStatusType { completed, cancelled, preparing, ready }

class OrderItem {
  final MenuItem item;
  final int quantity;

  OrderItem({required this.item, required this.quantity});
}

class Order {
  final String id;
  final String orderNumber;
  final DateTime date;
  final List<OrderItem> items;
  final double subtotal;
  final double tax;
  final double serviceFee;
  final double total;
  final OrderStatusType status;
  final String deliveryMethod; // 'pickup' or 'delivery'
  final String? location;
  final String? address;

  Order({
    required this.id,
    required this.orderNumber,
    required this.date,
    required this.items,
    required this.subtotal,
    required this.tax,
    required this.serviceFee,
    required this.total,
    required this.status,
    required this.deliveryMethod,
    this.location,
    this.address,
  });
}

// Sample order history data
final List<Order> orderHistory = [
  Order(
    id: '1',
    orderNumber: 'ORD-12345',
    date: DateTime.parse('2024-01-15T14:30:00'),
    items: [
      OrderItem(item: menuItems[0], quantity: 2),
      OrderItem(item: menuItems[4], quantity: 1),
    ],
    subtotal: 11.5,
    tax: 1.15,
    serviceFee: 1.5,
    total: 14.15,
    status: OrderStatusType.completed,
    deliveryMethod: 'pickup',
    location: 'Main Branch',
  ),
  Order(
    id: '2',
    orderNumber: 'ORD-12344',
    date: DateTime.parse('2024-01-12T10:15:00'),
    items: [
      OrderItem(item: menuItems[3], quantity: 1),
      OrderItem(item: menuItems[1], quantity: 2),
    ],
    subtotal: 12.75,
    tax: 1.28,
    serviceFee: 2.5,
    total: 16.53,
    status: OrderStatusType.completed,
    deliveryMethod: 'delivery',
    address: '123 Main Street, Barangay San Antonio, Makati City, Metro Manila',
  ),
  Order(
    id: '3',
    orderNumber: 'ORD-12343',
    date: DateTime.parse('2024-01-10T16:45:00'),
    items: [
      OrderItem(item: menuItems[6], quantity: 1),
      OrderItem(item: menuItems[7], quantity: 1),
    ],
    subtotal: 7.45,
    tax: 0.75,
    serviceFee: 1.5,
    total: 9.7,
    status: OrderStatusType.completed,
    deliveryMethod: 'pickup',
    location: 'BGC Branch',
  ),
  Order(
    id: '4',
    orderNumber: 'ORD-12342',
    date: DateTime.parse('2024-01-08T09:20:00'),
    items: [
      OrderItem(item: menuItems[2], quantity: 1),
      OrderItem(item: menuItems[5], quantity: 1),
    ],
    subtotal: 15.7,
    tax: 1.57,
    serviceFee: 2.5,
    total: 19.77,
    status: OrderStatusType.completed,
    deliveryMethod: 'delivery',
    address: '456 Business Ave, BGC, Taguig City, Metro Manila',
  ),
  Order(
    id: '5',
    orderNumber: 'ORD-12341',
    date: DateTime.parse('2024-01-05T13:10:00'),
    items: [OrderItem(item: menuItems[0], quantity: 3)],
    subtotal: 13.5,
    tax: 1.35,
    serviceFee: 1.5,
    total: 16.35,
    status: OrderStatusType.cancelled,
    deliveryMethod: 'pickup',
    location: 'Main Branch',
  ),
];

// Utility functions
String formatOrderDate(DateTime date) {
  final now = DateTime.now();
  final difference = now.difference(date);

  if (difference.inDays == 0) {
    return 'Today';
  } else if (difference.inDays == 1) {
    return 'Yesterday';
  } else if (difference.inDays < 7) {
    return '${difference.inDays} days ago';
  } else {
    final months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}

String getStatusColor(OrderStatusType status) {
  switch (status) {
    case OrderStatusType.completed:
      return '#4CAF50'; // accent color
    case OrderStatusType.cancelled:
      return '#9E9E9E'; // grey
    case OrderStatusType.preparing:
      return '#FF9800'; // orange
    case OrderStatusType.ready:
      return '#2196F3'; // blue
  }
}

String getStatusLabel(OrderStatusType status) {
  return status.toString().split('.').last[0].toUpperCase() +
      status.toString().split('.').last.substring(1);
}
