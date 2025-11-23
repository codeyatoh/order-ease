import 'package:flutter/material.dart';
import '../widgets/navigation/transparent_app_bar.dart';
import '../widgets/checkout/delivery_method_selector.dart';
import '../widgets/checkout/pickup_location_selector.dart';
import '../widgets/checkout/saved_address_selector.dart';
import '../widgets/common/primary_button.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({Key? key}) : super(key: key);

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  DeliveryMethod _deliveryMethod = DeliveryMethod.pickup;
  String _selectedPickupLocation = '1';
  String _selectedDeliveryAddress = '1';
  String _selectedPayment = 'cash';
  bool _isEWalletExpanded = false;
  String? _selectedEWallet;
  bool _isProcessing = false;

  double get _serviceFee =>
      _deliveryMethod == DeliveryMethod.pickup ? 1.5 : 2.5;
  double get _total => _deliveryMethod == DeliveryMethod.pickup ? 14.15 : 15.15;

  void _handlePaymentSelect(String method) {
    setState(() {
      _selectedPayment = method;
      if (method == 'ewallet') {
        _isEWalletExpanded = true;
      } else {
        _isEWalletExpanded = false;
        _selectedEWallet = null;
      }
    });
  }

  Future<void> _handlePlaceOrder() async {
    setState(() {
      _isProcessing = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    if (mounted) {
      setState(() {
        _isProcessing = false;
      });
      Navigator.of(context).pushNamed('/orders');
    }
  }

  @override
  Widget build(BuildContext context) {
    final paymentLabel = _deliveryMethod == DeliveryMethod.pickup
        ? 'Cash on Pickup'
        : 'Cash on Delivery';

    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF5),
      body: Column(
        children: [
          TransparentAppBar(title: 'Checkout', showBackButton: true),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  // Delivery Method
                  DeliveryMethodSelector(
                    selectedMethod: _deliveryMethod,
                    onSelect: (method) {
                      setState(() {
                        _deliveryMethod = method;
                      });
                    },
                  ),

                  // Conditional: Pickup Location or Delivery Address
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 300),
                    child: _deliveryMethod == DeliveryMethod.pickup
                        ? PickupLocationSelector(
                            key: const ValueKey('pickup'),
                            selectedLocationId: _selectedPickupLocation,
                            onSelect: (id) {
                              setState(() {
                                _selectedPickupLocation = id;
                              });
                            },
                          )
                        : SavedAddressSelector(
                            key: const ValueKey('delivery'),
                            selectedAddressId: _selectedDeliveryAddress,
                            onSelect: (id) {
                              setState(() {
                                _selectedDeliveryAddress = id;
                              });
                            },
                            onAddNew: () {
                              // Open address form modal
                            },
                          ),
                  ),

                  // Contact Information
                  _buildSection(
                    icon: Icons.person,
                    title: 'Contact Information',
                    child: Column(
                      children: [
                        _buildTextField('Full Name'),
                        const SizedBox(height: 12),
                        _buildTextField('Phone Number'),
                      ],
                    ),
                  ),

                  // Payment Method
                  _buildSection(
                    icon: Icons.payment,
                    title: 'Payment Method',
                    child: Column(
                      children: [
                        _buildPaymentOption('cash', paymentLabel),
                        const SizedBox(height: 8),
                        _buildPaymentOption('card', 'Credit/Debit Card'),
                        const SizedBox(height: 8),
                        _buildEWalletOption(),
                      ],
                    ),
                  ),

                  // Order Summary
                  _buildSection(
                    icon: Icons.receipt,
                    title: 'Order Summary',
                    child: Column(
                      children: [
                        _buildSummaryRow('Subtotal', '₱11.50'),
                        _buildSummaryRow('Tax', '₱1.15'),
                        _buildSummaryRow(
                          _deliveryMethod == DeliveryMethod.pickup
                              ? 'Service Fee'
                              : 'Delivery Fee',
                          '₱${_serviceFee.toStringAsFixed(2)}',
                        ),
                        const Divider(height: 24),
                        _buildSummaryRow(
                          'Total',
                          '₱${_total.toStringAsFixed(2)}',
                          isTotal: true,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
                  PrimaryButton(
                    text: 'Place Order',
                    onPressed: _handlePlaceOrder,
                    isLoading: _isProcessing,
                  ),
                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection({
    required IconData icon,
    required String title,
    required Widget child,
  }) {
    return Container(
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
            children: [
              Icon(icon, size: 20, color: const Color(0xFF8B4513)),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  fontFamily: 'Poppins',
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  Widget _buildTextField(String hint) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: const Color(0xFFF8F4F0),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Color(0xFF8B4513), width: 2),
        ),
      ),
    );
  }

  Widget _buildPaymentOption(String value, String label) {
    final isSelected = _selectedPayment == value;
    return GestureDetector(
      onTap: () => _handlePaymentSelect(value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF8B4513).withOpacity(0.1)
              : const Color(0xFFF8F4F0),
          border: Border.all(
            color: isSelected ? const Color(0xFF8B4513) : Colors.transparent,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Radio<String>(
              value: value,
              groupValue: _selectedPayment,
              onChanged: (v) => _handlePaymentSelect(v!),
              activeColor: const Color(0xFF8B4513),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                fontFamily: 'Poppins',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEWalletOption() {
    final isSelected = _selectedPayment == 'ewallet';
    return Column(
      children: [
        GestureDetector(
          onTap: () => _handlePaymentSelect('ewallet'),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFF8B4513).withOpacity(0.1)
                  : const Color(0xFFF8F4F0),
              border: Border.all(
                color: isSelected
                    ? const Color(0xFF8B4513)
                    : Colors.transparent,
                width: 2,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                Radio<String>(
                  value: 'ewallet',
                  groupValue: _selectedPayment,
                  onChanged: (v) => _handlePaymentSelect(v!),
                  activeColor: const Color(0xFF8B4513),
                ),
                const SizedBox(width: 8),
                const Text(
                  'E-Wallet',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    fontFamily: 'Poppins',
                  ),
                ),
                const Spacer(),
                AnimatedRotation(
                  turns: _isEWalletExpanded ? 0.5 : 0,
                  duration: const Duration(milliseconds: 300),
                  child: const Icon(Icons.keyboard_arrow_down, size: 20),
                ),
              ],
            ),
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          child: _isEWalletExpanded
              ? Padding(
                  padding: const EdgeInsets.only(left: 24, top: 8),
                  child: Column(
                    children: [
                      _buildEWalletSubOption('gcash', 'GCash'),
                      const SizedBox(height: 8),
                      _buildEWalletSubOption('maya', 'Maya'),
                    ],
                  ),
                )
              : const SizedBox.shrink(),
        ),
      ],
    );
  }

  Widget _buildEWalletSubOption(String value, String label) {
    final isSelected = _selectedEWallet == value;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedEWallet = value;
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue.shade50 : Colors.white,
          border: Border.all(
            color: isSelected ? Colors.blue : const Color(0xFFE0E0E0),
            width: isSelected ? 2 : 1,
          ),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Radio<String>(
              value: value,
              groupValue: _selectedEWallet,
              onChanged: (v) {
                setState(() {
                  _selectedEWallet = v;
                });
              },
              activeColor: Colors.blue,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                fontFamily: 'Poppins',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
              color: isTotal ? Colors.black : Colors.grey,
              fontFamily: 'Poppins',
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14,
              fontWeight: isTotal ? FontWeight.w600 : FontWeight.w400,
              color: isTotal ? const Color(0xFF8B4513) : Colors.black,
              fontFamily: 'Poppins',
            ),
          ),
        ],
      ),
    );
  }
}
