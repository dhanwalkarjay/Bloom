class Florist {
  final String id;
  final String shopName;
  final String city;
  final String tier;
  final double rating;
  final bool isOpen;

  const Florist({
    required this.id,
    required this.shopName,
    required this.city,
    required this.tier,
    required this.rating,
    required this.isOpen,
  });

  factory Florist.fromJson(Map<String, dynamic> json) {
    return Florist(
      id: json['id'] as String,
      shopName: json['shopName'] as String,
      city: json['city'] as String,
      tier: json['tier'] as String,
      rating: (json['rating'] as num).toDouble(),
      isOpen: json['isOpen'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'shopName': shopName,
      'city': city,
      'tier': tier,
      'rating': rating,
      'isOpen': isOpen,
    };
  }

  Florist copyWith({
    String? id,
    String? shopName,
    String? city,
    String? tier,
    double? rating,
    bool? isOpen,
  }) {
    return Florist(
      id: id ?? this.id,
      shopName: shopName ?? this.shopName,
      city: city ?? this.city,
      tier: tier ?? this.tier,
      rating: rating ?? this.rating,
      isOpen: isOpen ?? this.isOpen,
    );
  }
}
