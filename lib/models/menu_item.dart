class MenuItem {
  final String id;
  final String name;
  final String image;
  final double price;
  final String? description;
  final String? category;
  final bool? isFavorite;

  MenuItem({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    this.description,
    this.category,
    this.isFavorite,
  });
}

class CartItem {
  final MenuItem item;
  final int quantity;

  CartItem({required this.item, required this.quantity});

  CartItem copyWith({MenuItem? item, int? quantity}) {
    return CartItem(
      item: item ?? this.item,
      quantity: quantity ?? this.quantity,
    );
  }
}
