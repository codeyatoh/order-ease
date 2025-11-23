class SavedAddress {
  final String id;
  final String label;
  final String name;
  final String phone;
  final String street;
  final String barangay;
  final String city;
  final String province;
  final String? postalCode;
  final bool isDefault;

  SavedAddress({
    required this.id,
    required this.label,
    required this.name,
    required this.phone,
    required this.street,
    required this.barangay,
    required this.city,
    required this.province,
    this.postalCode,
    this.isDefault = false,
  });

  SavedAddress copyWith({
    String? id,
    String? label,
    String? name,
    String? phone,
    String? street,
    String? barangay,
    String? city,
    String? province,
    String? postalCode,
    bool? isDefault,
  }) {
    return SavedAddress(
      id: id ?? this.id,
      label: label ?? this.label,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      street: street ?? this.street,
      barangay: barangay ?? this.barangay,
      city: city ?? this.city,
      province: province ?? this.province,
      postalCode: postalCode ?? this.postalCode,
      isDefault: isDefault ?? this.isDefault,
    );
  }
}

class PickupLocation {
  final String id;
  final String name;
  final String address;
  final String hours;
  final String? distance;

  PickupLocation({
    required this.id,
    required this.name,
    required this.address,
    required this.hours,
    this.distance,
  });
}

// Sample data
final List<SavedAddress> savedAddresses = [
  SavedAddress(
    id: '1',
    label: 'Home',
    name: 'Algeya Enriquez',
    phone: '+63 912 345 6789',
    street: '123 Main Street',
    barangay: 'San Antonio',
    city: 'Makati City',
    province: 'Metro Manila',
    postalCode: '1203',
    isDefault: true,
  ),
  SavedAddress(
    id: '2',
    label: 'Office',
    name: 'Algeya Enriquez',
    phone: '+63 912 345 6789',
    street: '456 Business Ave',
    barangay: 'Fort Bonifacio',
    city: 'Taguig City',
    province: 'Metro Manila',
    postalCode: '1634',
  ),
  SavedAddress(
    id: '3',
    label: "Mom's House",
    name: 'Maria Doe',
    phone: '+63 923 456 7890',
    street: '789 Residential Road',
    barangay: 'Bahay Toro',
    city: 'Quezon City',
    province: 'Metro Manila',
    postalCode: '1106',
  ),
];

final List<PickupLocation> pickupLocations = [
  PickupLocation(
    id: '1',
    name: 'Main Branch',
    address: '123 Coffee Street, Downtown, Manila',
    hours: 'Open until 9:00 PM',
    distance: '1.2 km',
  ),
  PickupLocation(
    id: '2',
    name: 'BGC Branch',
    address: '456 High Street, BGC, Taguig',
    hours: 'Open until 10:00 PM',
    distance: '3.5 km',
  ),
  PickupLocation(
    id: '3',
    name: 'Makati Branch',
    address: '789 Ayala Avenue, Makati',
    hours: 'Open until 8:00 PM',
    distance: '2.8 km',
  ),
];

String getFullAddress(SavedAddress address) {
  final parts = [
    address.street,
    if (address.barangay.isNotEmpty) 'Barangay ${address.barangay}',
    address.city,
    address.province,
  ].where((part) => part.isNotEmpty);
  return parts.join(', ');
}
