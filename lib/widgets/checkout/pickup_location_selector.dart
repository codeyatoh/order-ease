import 'package:flutter/material.dart';
import '../../utils/address_data.dart';

class PickupLocationSelector extends StatefulWidget {
  final String selectedLocationId;
  final Function(String) onSelect;

  const PickupLocationSelector({
    Key? key,
    required this.selectedLocationId,
    required this.onSelect,
  }) : super(key: key);

  @override
  State<PickupLocationSelector> createState() => _PickupLocationSelectorState();
}

class _PickupLocationSelectorState extends State<PickupLocationSelector>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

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

    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
          CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
        );

    Future.delayed(const Duration(milliseconds: 200), () {
      if (mounted) _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: const [
                  Icon(Icons.place, color: Color(0xFF8B4513), size: 20),
                  SizedBox(width: 8),
                  Text(
                    'Pickup Location',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              ...pickupLocations.asMap().entries.map((entry) {
                final index = entry.key;
                final location = entry.value;
                return _buildLocationItem(location, index);
              }).toList(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLocationItem(PickupLocation location, int index) {
    final bool isSelected = widget.selectedLocationId == location.id;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 300 + (index * 50)),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(-20 * (1 - value), 0),
            child: child,
          ),
        );
      },
      child: GestureDetector(
        onTap: () => widget.onSelect(location.id),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          margin: const EdgeInsets.only(bottom: 8),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFF8B4513).withOpacity(0.1)
                : const Color(0xFFF8F4F0),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? const Color(0xFF8B4513) : Colors.transparent,
              width: 2,
            ),
          ),
          child: Row(
            children: [
              Radio<String>(
                value: location.id,
                groupValue: widget.selectedLocationId,
                onChanged: (value) {
                  if (value != null) widget.onSelect(value);
                },
                activeColor: const Color(0xFF8B4513),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      location.name,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      location.address,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.grey,
                        fontFamily: 'Poppins',
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time,
                          size: 12,
                          color: Color(0xFF8B4513),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          location.hours,
                          style: const TextStyle(
                            fontSize: 12,
                            color: Color(0xFF8B4513),
                            fontFamily: 'Poppins',
                          ),
                        ),
                        if (location.distance != null) ...[
                          const SizedBox(width: 12),
                          const Icon(
                            Icons.navigation,
                            size: 12,
                            color: Colors.grey,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            location.distance!,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
