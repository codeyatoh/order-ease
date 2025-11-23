import 'package:flutter/material.dart';
import '../../utils/address_data.dart';
import '../common/primary_button.dart';

class AddressFormModal extends StatefulWidget {
  final SavedAddress? editAddress;
  final Function(SavedAddress) onSave;

  const AddressFormModal({Key? key, this.editAddress, required this.onSave})
    : super(key: key);

  static Future<void> show(
    BuildContext context, {
    SavedAddress? editAddress,
    required Function(SavedAddress) onSave,
  }) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      isDismissible: true,
      builder: (context) =>
          AddressFormModal(editAddress: editAddress, onSave: onSave),
    );
  }

  @override
  State<AddressFormModal> createState() => _AddressFormModalState();
}

class _AddressFormModalState extends State<AddressFormModal>
    with SingleTickerProviderStateMixin {
  late String _label;
  late TextEditingController _customLabelController;
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _streetController;
  late TextEditingController _barangayController;
  late TextEditingController _cityController;
  late TextEditingController _provinceController;
  late TextEditingController _postalCodeController;
  late bool _isDefault;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize controllers
    if (widget.editAddress != null) {
      _label = widget.editAddress!.label;
      _nameController = TextEditingController(text: widget.editAddress!.name);
      _phoneController = TextEditingController(text: widget.editAddress!.phone);
      _streetController = TextEditingController(
        text: widget.editAddress!.street,
      );
      _barangayController = TextEditingController(
        text: widget.editAddress!.barangay,
      );
      _cityController = TextEditingController(text: widget.editAddress!.city);
      _provinceController = TextEditingController(
        text: widget.editAddress!.province,
      );
      _postalCodeController = TextEditingController(
        text: widget.editAddress!.postalCode ?? '',
      );
      _isDefault = widget.editAddress!.isDefault;
      _customLabelController = TextEditingController();
    } else {
      _label = 'Home';
      _customLabelController = TextEditingController();
      _nameController = TextEditingController();
      _phoneController = TextEditingController();
      _streetController = TextEditingController();
      _barangayController = TextEditingController();
      _cityController = TextEditingController();
      _provinceController = TextEditingController();
      _postalCodeController = TextEditingController();
      _isDefault = false;
    }

    // Setup animations
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );

    _slideAnimation = Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _animationController, curve: Curves.easeOut),
        );

    _animationController.forward();
  }

  @override
  void dispose() {
    _customLabelController.dispose();
    _nameController.dispose();
    _phoneController.dispose();
    _streetController.dispose();
    _barangayController.dispose();
    _cityController.dispose();
    _provinceController.dispose();
    _postalCodeController.dispose();
    _animationController.dispose();
    super.dispose();
  }

  bool get _isValid {
    if (_label == 'Other' && _customLabelController.text.trim().isEmpty) {
      return false;
    }
    return _nameController.text.trim().isNotEmpty &&
        _phoneController.text.trim().isNotEmpty &&
        _streetController.text.trim().isNotEmpty &&
        _barangayController.text.trim().isNotEmpty &&
        _cityController.text.trim().isNotEmpty &&
        _provinceController.text.trim().isNotEmpty;
  }

  void _handleSubmit() {
    final finalLabel = _label == 'Other' ? _customLabelController.text : _label;

    final address = SavedAddress(
      id: widget.editAddress?.id ?? DateTime.now().toString(),
      label: finalLabel,
      name: _nameController.text,
      phone: _phoneController.text,
      street: _streetController.text,
      barangay: _barangayController.text,
      city: _cityController.text,
      province: _provinceController.text,
      postalCode: _postalCodeController.text.isEmpty
          ? null
          : _postalCodeController.text,
      isDefault: _isDefault,
    );

    widget.onSave(address);
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).pop(),
      child: Container(
        color: Colors.transparent,
        child: GestureDetector(
          onTap: () {}, // Prevents closing when tapping inside modal
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SlideTransition(
              position: _slideAnimation,
              child: Align(
                alignment: Alignment.bottomCenter,
                child: Container(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.9,
                  ),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(24),
                      topRight: Radius.circular(24),
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _buildHeader(),
                      Flexible(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(16),
                          child: _buildForm(),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFF0F0F0))),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              widget.editAddress != null ? 'Edit Address' : 'Add New Address',
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                fontFamily: 'Poppins',
              ),
            ),
          ),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.close),
            color: Colors.grey,
          ),
        ],
      ),
    );
  }

  Widget _buildForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLabelSelection(),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _nameController,
          label: 'Full Name',
          hint: 'Enter recipient name',
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _phoneController,
          label: 'Phone Number',
          hint: '+63 912 345 6789',
          keyboardType: TextInputType.phone,
        ),
        const SizedBox(height: 24),
        const Text(
          'Address Details',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.grey,
            fontFamily: 'Poppins',
          ),
        ),
        const Divider(height: 20),
        _buildTextField(
          controller: _streetController,
          label: 'Street Address',
          hint: 'House/Building No., Street Name',
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _barangayController,
          label: 'Barangay',
          hint: 'Enter barangay',
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(
              child: _buildTextField(
                controller: _cityController,
                label: 'City',
                hint: 'City',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _buildTextField(
                controller: _provinceController,
                label: 'Province',
                hint: 'Province',
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildTextField(
          controller: _postalCodeController,
          label: 'Postal Code',
          hint: 'e.g., 1203',
          optional: true,
          keyboardType: TextInputType.number,
        ),
        const SizedBox(height: 16),
        _buildDefaultCheckbox(),
        const SizedBox(height: 24),
        ListenableBuilder(
          listenable: Listenable.merge([
            _nameController,
            _phoneController,
            _streetController,
            _barangayController,
            _cityController,
            _provinceController,
            _customLabelController,
          ]),
          builder: (context, child) {
            return PrimaryButton(
              text: widget.editAddress != null ? 'Save Changes' : 'Add Address',
              onPressed: _handleSubmit,
              disabled: !_isValid,
            );
          },
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildLabelSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Label',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            fontFamily: 'Poppins',
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: ['Home', 'Office', 'Other'].map((labelOption) {
            final isSelected = _label == labelOption;
            return Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: GestureDetector(
                  onTap: () {
                    setState(() {
                      _label = labelOption;
                    });
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF8B4513).withOpacity(0.1)
                          : Colors.transparent,
                      border: Border.all(
                        color: isSelected
                            ? const Color(0xFF8B4513)
                            : const Color(0xFFE0E0E0),
                        width: 2,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      children: [
                        Icon(
                          labelOption == 'Home'
                              ? Icons.home
                              : labelOption == 'Office'
                              ? Icons.work
                              : Icons.place,
                          size: 20,
                          color: isSelected
                              ? const Color(0xFF8B4513)
                              : Colors.grey,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          labelOption,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            fontFamily: 'Poppins',
                            color: isSelected
                                ? const Color(0xFF8B4513)
                                : Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        if (_label == 'Other')
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.only(top: 8),
            child: TextField(
              controller: _customLabelController,
              decoration: InputDecoration(
                hintText: 'Enter custom label',
                filled: true,
                fillColor: const Color(0xFFF8F4F0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color(0xFF8B4513),
                    width: 2,
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    bool optional = false,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                fontFamily: 'Poppins',
              ),
            ),
            if (optional)
              const Text(
                ' (Optional)',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey,
                  fontFamily: 'Poppins',
                ),
              ),
          ],
        ),
        const SizedBox(height: 8),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: const Color(0xFFF8F4F0),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFFE0E0E0)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(color: Color(0xFF8B4513), width: 2),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDefaultCheckbox() {
    return Row(
      children: [
        Checkbox(
          value: _isDefault,
          onChanged: (value) {
            setState(() {
              _isDefault = value ?? false;
            });
          },
          activeColor: const Color(0xFF8B4513),
        ),
        const Text(
          'Set as default address',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            fontFamily: 'Poppins',
          ),
        ),
      ],
    );
  }
}
