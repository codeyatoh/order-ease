import '../../models/menu_item.dart';

// Categories
const List<String> categories = [
  'All',
  'Coffee',
  'Tea',
  'Pastries',
  'Sandwiches',
  'Desserts',
  'Smoothies',
];

// Menu Items with realistic Philippine peso prices
final List<MenuItem> menuItems = [
  MenuItem(
    id: '1',
    name: 'Cappuccino',
    description:
        'Rich espresso perfectly balanced with velvety steamed milk and topped with a thick, creamy layer of microfoam.',
    price: 150.00,
    image:
        'https://images.unsplash.com/photo-1572442388796-11668a67e53d?ixlib=rb-1.2.1&auto=format&fit=crop&w=700&q=80',
    category: 'Coffee',
    isFavorite: true,
  ),
  MenuItem(
    id: '2',
    name: 'Croissant',
    description:
        'Authentic French-style croissant with dozens of buttery, flaky layers and a perfectly golden-brown crust. Baked fresh daily.',
    price: 125.00,
    image:
        'https://images.unsplash.com/photo-1555507036-ab1f4038808a?ixlib=rb-1.2.1&auto=format&fit=crop&w=700&q=80',
    category: 'Pastries',
  ),
  MenuItem(
    id: '3',
    name: 'Avocado Toast',
    description:
        'Artisan sourdough bread toasted to perfection and topped with creamy mashed avocado, fresh cherry tomatoes, and microgreens.',
    price: 295.00,
    image:
        'https://images.unsplash.com/photo-1588137378633-dea1336ce1e2?ixlib=rb-1.2.1&auto=format&fit=crop&w=700&q=80',
    category: 'Sandwiches',
  ),
  MenuItem(
    id: '4',
    name: 'Matcha Latte',
    description:
        'Premium ceremonial-grade matcha green tea from Japan, carefully whisked and blended with silky steamed milk.',
    price: 175.00,
    image:
        'https://images.unsplash.com/photo-1536256263959-770b48d82b0a?ixlib=rb-1.2.1&auto=format&fit=crop&w=700&q=80',
    category: 'Tea',
  ),
  MenuItem(
    id: '5',
    name: 'Chocolate Chip Cookie',
    description:
        'Classic homemade cookie baked fresh throughout the day with premium Belgian chocolate chips. Perfectly crispy edge with a soft, chewy center.',
    price: 85.00,
    image:
        'https://images.unsplash.com/photo-1499636136210-6f4ee915583e?ixlib=rb-1.2.1&auto=format&fit=crop&w=700&q=80',
    category: 'Desserts',
    isFavorite: true,
  ),
  MenuItem(
    id: '6',
    name: 'Berry Smoothie',
    description:
        'Refreshing blend of fresh strawberries, blueberries, raspberries, and blackberries with banana and almond milk. Naturally sweetened.',
    price: 220.00,
    image:
        'https://uploadthingy.s3.us-west-1.amazonaws.com/617DgDA6YB6ev6KiDKuhLz/Blueberry-Raspberry-Smoothie-Evergreen-Kitchen-1.jpg',
    category: 'Smoothies',
  ),
  MenuItem(
    id: '7',
    name: 'Americano',
    description:
        'Bold and smooth espresso diluted with hot water to create a rich, full-bodied coffee experience. Made with our signature espresso blend.',
    price: 120.00,
    image:
        'https://images.unsplash.com/photo-1551030173-122aabc4489c?ixlib=rb-1.2.1&auto=format&fit=crop&w=700&q=80',
    category: 'Coffee',
  ),
  MenuItem(
    id: '8',
    name: 'Blueberry Muffin',
    description:
        'Moist and fluffy bakery-style muffin generously loaded with plump, juicy fresh blueberries. Topped with a delicate sugar crumble.',
    price: 130.00,
    image:
        'https://uploadthingy.s3.us-west-1.amazonaws.com/2o1vAF5Quo13YDRJ7FFeyA/Blueberry-Muffins-Social-Media-4517-2.jpg',
    category: 'Pastries',
  ),
];

// Popular items (favorites)
List<MenuItem> get popularItems =>
    menuItems.where((item) => item.isFavorite == true).toList();
