class Address {
  final String label;
  final String fullAddress;
  final String recipientName;
  final String recipientPhone;

  const Address({
    required this.label,
    required this.fullAddress,
    required this.recipientName,
    required this.recipientPhone,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      label: json['label'] as String,
      fullAddress: json['fullAddress'] as String,
      recipientName: json['recipientName'] as String,
      recipientPhone: json['recipientPhone'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'label': label,
      'fullAddress': fullAddress,
      'recipientName': recipientName,
      'recipientPhone': recipientPhone,
    };
  }

  Address copyWith({
    String? label,
    String? fullAddress,
    String? recipientName,
    String? recipientPhone,
  }) {
    return Address(
      label: label ?? this.label,
      fullAddress: fullAddress ?? this.fullAddress,
      recipientName: recipientName ?? this.recipientName,
      recipientPhone: recipientPhone ?? this.recipientPhone,
    );
  }
}

class AppUser {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String country;
  final String preferredCurrency;
  final String preferredLanguage;
  final List<Address> addresses;

  const AppUser({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.country,
    required this.preferredCurrency,
    required this.preferredLanguage,
    required this.addresses,
  });

  factory AppUser.fromJson(Map<String, dynamic> json) {
    return AppUser(
      id: json['id'] as String,
      name: json['name'] as String,
      phone: json['phone'] as String,
      email: json['email'] as String,
      country: json['country'] as String,
      preferredCurrency: json['preferredCurrency'] as String,
      preferredLanguage: json['preferredLanguage'] as String,
      addresses: (json['addresses'] as List? ?? const [])
          .map(
            (address) =>
                Address.fromJson(Map<String, dynamic>.from(address as Map)),
          )
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'phone': phone,
      'email': email,
      'country': country,
      'preferredCurrency': preferredCurrency,
      'preferredLanguage': preferredLanguage,
      'addresses': addresses.map((address) => address.toJson()).toList(),
    };
  }

  AppUser copyWith({
    String? id,
    String? name,
    String? phone,
    String? email,
    String? country,
    String? preferredCurrency,
    String? preferredLanguage,
    List<Address>? addresses,
  }) {
    return AppUser(
      id: id ?? this.id,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      email: email ?? this.email,
      country: country ?? this.country,
      preferredCurrency: preferredCurrency ?? this.preferredCurrency,
      preferredLanguage: preferredLanguage ?? this.preferredLanguage,
      addresses: addresses ?? this.addresses,
    );
  }
}
