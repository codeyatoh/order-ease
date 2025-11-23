import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TransparentAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBackButton;
  final int cartItemCount;
  final bool useScriptFont;
  final VoidCallback? onBackPressed;
  final VoidCallback? onCartPressed;

  const TransparentAppBar({
    Key? key,
    required this.title,
    this.showBackButton = false,
    this.cartItemCount = 0,
    this.useScriptFont = false,
    this.onBackPressed,
    this.onCartPressed,
  }) : super(key: key);

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFFFFBF5).withOpacity(0.95),
        border: Border(
          bottom: BorderSide(
            color: Colors.grey.shade200.withOpacity(0.5),
            width: 1,
          ),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              // Back button
              if (showBackButton)
                GestureDetector(
                  onTap: onBackPressed ?? () => Navigator.of(context).pop(),
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    child: const Icon(
                      Icons.arrow_back,
                      size: 24,
                      color: Color(0xFF2D2D2D),
                    ),
                  ),
                ),
              if (showBackButton) const SizedBox(width: 8),

              // Title
              Expanded(
                child: Text(
                  title,
                  style: useScriptFont
                      ? GoogleFonts.pacifico(
                          fontSize: 24,
                          color: const Color(0xFF2D2D2D),
                        )
                      : GoogleFonts.poppins(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF2D2D2D),
                        ),
                ),
              ),

              // Cart button
              GestureDetector(
                onTap: onCartPressed,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      const Icon(
                        Icons.shopping_cart,
                        size: 24,
                        color: Color(0xFF2D2D2D),
                      ),
                      if (cartItemCount > 0)
                        Positioned(
                          top: -8,
                          right: -8,
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: const BoxDecoration(
                              color: Color(0xFFFF6B35),
                              shape: BoxShape.circle,
                            ),
                            constraints: const BoxConstraints(
                              minWidth: 20,
                              minHeight: 20,
                            ),
                            child: Center(
                              child: Text(
                                cartItemCount > 9
                                    ? '9+'
                                    : cartItemCount.toString(),
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                  fontFamily: 'Poppins',
                                ),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
