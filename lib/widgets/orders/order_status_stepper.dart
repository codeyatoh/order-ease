import 'package:flutter/material.dart';

enum OrderStatus { received, preparing, ready, completed }

class OrderStep {
  final OrderStatus status;
  final String label;
  final IconData icon;

  OrderStep({required this.status, required this.label, required this.icon});
}

class OrderStatusStepper extends StatefulWidget {
  final OrderStatus currentStatus;

  const OrderStatusStepper({Key? key, required this.currentStatus})
    : super(key: key);

  @override
  State<OrderStatusStepper> createState() => _OrderStatusStepperState();
}

class _OrderStatusStepperState extends State<OrderStatusStepper>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _progressAnimation;

  final List<OrderStep> steps = [
    OrderStep(
      status: OrderStatus.received,
      label: 'Received',
      icon: Icons.check,
    ),
    OrderStep(
      status: OrderStatus.preparing,
      label: 'Preparing',
      icon: Icons.coffee,
    ),
    OrderStep(
      status: OrderStatus.ready,
      label: 'Ready',
      icon: Icons.shopping_bag,
    ),
    OrderStep(
      status: OrderStatus.completed,
      label: 'Complete',
      icon: Icons.check_circle,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    final currentIndex = _getStatusIndex(widget.currentStatus);
    _progressAnimation =
        Tween<double>(
          begin: 0.0,
          end: currentIndex / (steps.length - 1),
        ).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Curves.easeInOut,
          ),
        );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  int _getStatusIndex(OrderStatus status) {
    return steps.indexWhere((step) => step.status == status);
  }

  @override
  Widget build(BuildContext context) {
    final currentIndex = _getStatusIndex(widget.currentStatus);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Stack(
        children: [
          // Background progress bar
          Positioned(
            top: 20,
            left: 40,
            right: 40,
            child: Container(
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),

          // Animated progress bar
          Positioned(
            top: 20,
            left: 40,
            right: 40,
            child: AnimatedBuilder(
              animation: _progressAnimation,
              builder: (context, child) {
                return FractionallySizedBox(
                  alignment: Alignment.centerLeft,
                  widthFactor: _progressAnimation.value,
                  child: Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: const Color(0xFF8B4513),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                );
              },
            ),
          ),

          // Steps
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: steps.asMap().entries.map((entry) {
              final index = entry.key;
              final step = entry.value;
              final isCompleted = index <= currentIndex;
              final isCurrent = index == currentIndex;

              return Expanded(
                child: _buildStep(
                  step: step,
                  index: index,
                  isCompleted: isCompleted,
                  isCurrent: isCurrent,
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildStep({
    required OrderStep step,
    required int index,
    required bool isCompleted,
    required bool isCurrent,
  }) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 300 + (index * 200)),
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.scale(scale: 0.8 + (0.2 * value), child: child),
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            alignment: Alignment.center,
            children: [
              // Pulse effect for current step
              if (isCurrent)
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 1.0, end: 1.5),
                  duration: const Duration(milliseconds: 1500),
                  builder: (context, scale, child) {
                    return Transform.scale(
                      scale: scale,
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(
                            0xFF8B4513,
                          ).withOpacity(0.5 - (scale - 1.0)),
                        ),
                      ),
                    );
                  },
                ),

              // Step circle
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: isCompleted
                      ? const Color(0xFF8B4513)
                      : Colors.grey.shade200,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  step.icon,
                  color: isCompleted ? Colors.white : Colors.grey,
                  size: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            step.label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontFamily: 'Poppins',
              color: isCompleted ? const Color(0xFF8B4513) : Colors.grey,
              fontWeight: isCompleted ? FontWeight.w500 : FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}
