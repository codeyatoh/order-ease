import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/navigation/transparent_app_bar.dart';
import '../widgets/navigation/bottom_navbar.dart';
import '../widgets/menu/menu_item_card.dart';
import '../utils/sample_data.dart';
import '../utils/responsive_helper.dart';
import '../models/menu_item.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({Key? key}) : super(key: key);

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late List<MenuItem> _favorites;
  int _cartCount = 0;

  @override
  void initState() {
    super.initState();
    _favorites = menuItems.where((item) => item.isFavorite == true).toList();
  }

  void _handleToggleFavorite(String id) {
    setState(() {
      _favorites.removeWhere((item) => item.id == id);
    });
  }

  void _handleAddToCart(MenuItem item) {
    setState(() {
      _cartCount++;
    });
  }

  void _handleItemClick(MenuItem item) {
    Navigator.of(context).pushNamed('/item/${item.id}');
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, constraints) {
        final r = context.r;

        return Scaffold(
          backgroundColor: const Color(0xFFFFFBF5),
          body: Column(
            children: [
              TransparentAppBar(
                title: 'Favorites',
                showBackButton: true,
                cartItemCount: _cartCount,
                onCartPressed: () => Navigator.of(context).pushNamed('/cart'),
              ),
              Expanded(
                child: _favorites.isEmpty
                    ? Center(
                        child: TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0.9, end: 1.0),
                          duration: const Duration(milliseconds: 300),
                          builder: (context, scale, child) {
                            return Transform.scale(scale: scale, child: child);
                          },
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: EdgeInsets.all(r.spacing * 1.5),
                                decoration: const BoxDecoration(
                                  color: Color(0xFFF8F4F0),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.favorite_border,
                                  size: r.sp(3),
                                  color: Colors.grey,
                                ),
                              ),
                              SizedBox(height: r.spacing),
                              Text(
                                'No Favorites Yet',
                                style: GoogleFonts.poppins(
                                  fontSize: r.h2Clamped,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              SizedBox(height: r.spacingSmall),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: r.padding * 2,
                                ),
                                child: Text(
                                  'Start adding items to your favorites by tapping the heart icon on any item',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.poppins(
                                    fontSize: r.bodyClamped,
                                    color: Colors.grey,
                                  ),
                                ),
                              ),
                              SizedBox(height: r.spacingLarge),
                              ElevatedButton(
                                onPressed: () =>
                                    Navigator.of(context).pushNamed('/home'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF8B4513),
                                  padding: EdgeInsets.symmetric(
                                    horizontal: r.spacing * 2,
                                    vertical: r.spacing,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                child: Text(
                                  'Browse Menu',
                                  style: GoogleFonts.poppins(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : SingleChildScrollView(
                        padding: EdgeInsets.all(r.padding),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${_favorites.length} ${_favorites.length == 1 ? 'Item' : 'Items'}',
                              style: GoogleFonts.poppins(
                                fontSize: r.h3Clamped,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: r.spacing),
                            GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: r.gridColumns,
                                    crossAxisSpacing: r.spacing,
                                    mainAxisSpacing: r.spacing,
                                    childAspectRatio: r.responsiveValue(
                                      mobile: 0.65,
                                      tablet: 0.68,
                                      desktop: 0.72,
                                    ),
                                  ),
                              itemCount: _favorites.length,
                              itemBuilder: (context, index) {
                                final item = _favorites[index];
                                return TweenAnimationBuilder<double>(
                                  tween: Tween(begin: 0.0, end: 1.0),
                                  duration: Duration(
                                    milliseconds: 300 + (index * 50),
                                  ),
                                  builder: (context, value, child) {
                                    return Opacity(
                                      opacity: value,
                                      child: Transform.translate(
                                        offset: Offset(0, 20 * (1 - value)),
                                        child: child,
                                      ),
                                    );
                                  },
                                  child: MenuItemCard(
                                    item: item,
                                    onAddToCart: () => _handleAddToCart(item),
                                    onToggleFavorite: () =>
                                        _handleToggleFavorite(item.id),
                                    onClick: () => _handleItemClick(item),
                                  ),
                                );
                              },
                            ),
                            SizedBox(
                              height: r.responsiveValue(
                                mobile: 80,
                                tablet: 100,
                                desktop: 120,
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
            ],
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
      },
    );
  }
}
