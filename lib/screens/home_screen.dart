import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../widgets/navigation/transparent_app_bar.dart';
import '../widgets/navigation/bottom_navbar.dart';
import '../widgets/common/search_bar.dart' as custom;
import '../widgets/menu/category_chips.dart';
import '../widgets/menu/menu_item_card.dart';
import '../utils/sample_data.dart';
import '../utils/responsive_helper.dart';
import '../models/menu_item.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  String _selectedCategory = 'All';
  String _searchQuery = '';
  int _cartCount = 0;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  List<MenuItem> get _filteredItems {
    return menuItems.where((item) {
      final matchesCategory =
          _selectedCategory == 'All' || item.category == _selectedCategory;
      final matchesSearch =
          item.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          (item.description?.toLowerCase().contains(
                _searchQuery.toLowerCase(),
              ) ??
              false);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void _handleAddToCart(MenuItem item) {
    setState(() {
      _cartCount++;
    });
  }

  void _handleToggleFavorite(String id) {
    // In a real app, update favorites state
  }

  void _handleItemClick(MenuItem item) {
    Navigator.of(context).pushNamed('/item/${item.id}');
  }

  @override
  Widget build(BuildContext context) {
    return ResponsiveBuilder(
      builder: (context, constraints) {
        final responsive = context.r;

        return Scaffold(
          backgroundColor: const Color(0xFFFFFBF5),
          body: FadeTransition(
            opacity: _fadeAnimation,
            child: Column(
              children: [
                TransparentAppBar(
                  title: 'OrderEase',
                  cartItemCount: _cartCount,
                  useScriptFont: true,
                  onCartPressed: () => Navigator.of(context).pushNamed('/cart'),
                ),
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Search bar
                        Padding(
                          padding: EdgeInsets.all(responsive.padding),
                          child: custom.SearchBarWidget(
                            onSearch: (query) {
                              setState(() {
                                _searchQuery = query;
                              });
                            },
                          ),
                        ),

                        // Category chips
                        CategoryChips(
                          categories: categories,
                          onSelect: (category) {
                            setState(() {
                              _selectedCategory = category;
                            });
                          },
                        ),

                        // Popular section
                        if (_selectedCategory == 'All' && _searchQuery.isEmpty)
                          Padding(
                            padding: EdgeInsets.all(responsive.padding),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Popular Now',
                                      style: GoogleFonts.poppins(
                                        fontSize: responsive.h2,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    TextButton(
                                      onPressed: () {},
                                      child: Text(
                                        'See All',
                                        style: GoogleFonts.poppins(
                                          color: const Color(0xFF8B4513),
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: responsive.spacing),
                                ConstrainedBox(
                                  constraints: BoxConstraints(
                                    maxHeight: responsive.responsiveValue(
                                      mobile: 360,
                                      tablet: 400,
                                      desktop: 440,
                                    ),
                                  ),
                                  child: ListView.builder(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: popularItems.length,
                                    itemBuilder: (context, index) {
                                      final item = popularItems[index];
                                      return TweenAnimationBuilder<double>(
                                        tween: Tween(begin: 0.0, end: 1.0),
                                        duration: Duration(
                                          milliseconds: 300 + (index * 100),
                                        ),
                                        builder: (context, value, child) {
                                          return Opacity(
                                            opacity: value,
                                            child: Transform.translate(
                                              offset: Offset(
                                                0,
                                                20 * (1 - value),
                                              ),
                                              child: child,
                                            ),
                                          );
                                        },
                                        child: Container(
                                          width: responsive.responsiveValue(
                                            mobile: constraints.maxWidth * 0.7,
                                            tablet: 280,
                                            desktop: 320,
                                          ),
                                          margin: EdgeInsets.only(
                                            right: responsive.spacing,
                                          ),
                                          child: MenuItemCard(
                                            item: item,
                                            onAddToCart: () =>
                                                _handleAddToCart(item),
                                            onToggleFavorite: () =>
                                                _handleToggleFavorite(item.id),
                                            onClick: () =>
                                                _handleItemClick(item),
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),

                        // Full menu / filtered items
                        Padding(
                          padding: EdgeInsets.all(responsive.padding),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    child: Text(
                                      _searchQuery.isNotEmpty
                                          ? 'Search Results'
                                          : _selectedCategory == 'All'
                                          ? 'Full Menu'
                                          : _selectedCategory,
                                      style: GoogleFonts.poppins(
                                        fontSize: responsive.h2,
                                        fontWeight: FontWeight.w600,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  TextButton(
                                    onPressed: () {},
                                    child: Text(
                                      'Filter',
                                      style: GoogleFonts.poppins(
                                        color: const Color(0xFF8B4513),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: responsive.spacing),
                              _filteredItems.isEmpty
                                  ? Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 40,
                                      ),
                                      child: Center(
                                        child: Text(
                                          'No items found. Try another search.',
                                          style: GoogleFonts.poppins(
                                            color: Colors.grey,
                                          ),
                                        ),
                                      ),
                                    )
                                  : GridView.builder(
                                      shrinkWrap: true,
                                      physics:
                                          const NeverScrollableScrollPhysics(),
                                      gridDelegate:
                                          SliverGridDelegateWithFixedCrossAxisCount(
                                            crossAxisCount:
                                                responsive.gridColumns,
                                            crossAxisSpacing:
                                                responsive.spacing,
                                            mainAxisSpacing: responsive.spacing,
                                            childAspectRatio: responsive
                                                .responsiveValue(
                                                  mobile: 0.65,
                                                  tablet: 0.68,
                                                  desktop: 0.72,
                                                ),
                                          ),
                                      itemCount: _filteredItems.length,
                                      itemBuilder: (context, index) {
                                        final item = _filteredItems[index];
                                        return TweenAnimationBuilder<double>(
                                          tween: Tween(begin: 0.0, end: 1.0),
                                          duration: Duration(
                                            milliseconds: 300 + (index * 50),
                                          ),
                                          builder: (context, value, child) {
                                            return Opacity(
                                              opacity: value,
                                              child: Transform.translate(
                                                offset: Offset(
                                                  0,
                                                  20 * (1 - value),
                                                ),
                                                child: child,
                                              ),
                                            );
                                          },
                                          child: MenuItemCard(
                                            item: item,
                                            onAddToCart: () =>
                                                _handleAddToCart(item),
                                            onToggleFavorite: () =>
                                                _handleToggleFavorite(item.id),
                                            onClick: () =>
                                                _handleItemClick(item),
                                          ),
                                        );
                                      },
                                    ),
                            ],
                          ),
                        ),
                        SizedBox(
                          height: responsive.responsiveValue(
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
          ),
          bottomNavigationBar: BottomNavbar(
            currentIndex: 0,
            onTap: (index) {
              if (index == 1) Navigator.of(context).pushNamed('/order-status');
              if (index == 2) Navigator.of(context).pushNamed('/profile');
            },
          ),
        );
      },
    );
  }
}
