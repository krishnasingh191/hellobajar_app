class ProductModel {
  final int id;
  final String name;
  final String? description;
  final double price;
  final double? costPrice;
  final String mainImage;
  final String? category;
  final bool inStock;

  const ProductModel({
    required this.id,
    required this.name,
    this.description,
    required this.price,
    this.costPrice,
    required this.mainImage,
    this.category,
    this.inStock = true,
  });

  /// Get discount percentage if product has cost price
  int? get discountPercent {
    if (costPrice == null || costPrice! <= price) return null;
    return (((costPrice! - price) / costPrice!) * 100).round();
  }

  /// Check if product has discount
  bool get hasDiscount => discountPercent != null && discountPercent! > 0;

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: _parseInt(json['id']),
      name: json['name'] ?? '',
      description: json['description'],
      price: _parseDouble(json['price']),
      costPrice: _parseDouble(json['cost_price']),
      mainImage: json['main_image'] ?? json['image'] ?? '',
      category: json['category'],
      inStock: json['in_stock'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'cost_price': costPrice,
      'main_image': mainImage,
      'category': category,
      'in_stock': inStock,
    };
  }

  /// Helper function to parse int safely
  static int _parseInt(dynamic value) {
    if (value is int) return value;
    if (value is double) return value.toInt();
    if (value is String) return int.tryParse(value) ?? 0;
    return 0;
  }

  /// Helper function to parse double safely
  static double _parseDouble(dynamic value) {
    if (value is double) return value;
    if (value is int) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }
}