class Product {
  final String id;
  final String title;
  final String description;
  final String category;
  final List<String> occasionTags;
  final List<String> colorTags;
  final double price;
  final String currency;
  final bool isLux;
  final String? designerNote;
  final List<String> images;
  final int stockCount;
  final double rating;
  final int reviewCount;
  final bool isBestseller;

  const Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.occasionTags,
    required this.colorTags,
    required this.price,
    required this.currency,
    required this.isLux,
    this.designerNote,
    required this.images,
    required this.stockCount,
    required this.rating,
    required this.reviewCount,
    required this.isBestseller,
  });

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      category: json['category'] as String,
      occasionTags: List<String>.from(
        json['occasionTags'] as List? ?? const [],
      ),
      colorTags: List<String>.from(json['colorTags'] as List? ?? const []),
      price: (json['price'] as num).toDouble(),
      currency: json['currency'] as String,
      isLux: json['isLux'] as bool,
      designerNote: json['designerNote'] as String?,
      images: List<String>.from(json['images'] as List? ?? const []),
      stockCount: json['stockCount'] as int,
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['reviewCount'] as int,
      isBestseller: json['isBestseller'] as bool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'occasionTags': occasionTags,
      'colorTags': colorTags,
      'price': price,
      'currency': currency,
      'isLux': isLux,
      'designerNote': designerNote,
      'images': images,
      'stockCount': stockCount,
      'rating': rating,
      'reviewCount': reviewCount,
      'isBestseller': isBestseller,
    };
  }

  Product copyWith({
    String? id,
    String? title,
    String? description,
    String? category,
    List<String>? occasionTags,
    List<String>? colorTags,
    double? price,
    String? currency,
    bool? isLux,
    String? designerNote,
    List<String>? images,
    int? stockCount,
    double? rating,
    int? reviewCount,
    bool? isBestseller,
  }) {
    return Product(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      category: category ?? this.category,
      occasionTags: occasionTags ?? this.occasionTags,
      colorTags: colorTags ?? this.colorTags,
      price: price ?? this.price,
      currency: currency ?? this.currency,
      isLux: isLux ?? this.isLux,
      designerNote: designerNote ?? this.designerNote,
      images: images ?? this.images,
      stockCount: stockCount ?? this.stockCount,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      isBestseller: isBestseller ?? this.isBestseller,
    );
  }
}
