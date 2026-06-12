class AllProductModel {
  final String id;
  final String name;
  final List<String> images;
  final String description;
  final num rating; // Use 'num' to handle both int and double
  final num originalPrice;
  final num sellingPrice;
  final num discountPercentage;
  final int stock;
  final List<String> tags;
  final CategoryId? categoryId;
  final bool status;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  AllProductModel({
    required this.id,
    required this.name,
    this.images = const [],
    required this.description,
    this.rating = 0,
    required this.originalPrice,
    required this.sellingPrice,
    this.discountPercentage = 0.0,
    this.stock = 0,
    this.tags = const [],
    this.categoryId,
    this.status = true,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory AllProductModel.fromJson(Map<String, dynamic> json) {
    return AllProductModel(
      // Using '_id' because many MongoDB-based APIs use that instead of 'id'
      id: json['_id'] ?? json['id'] ?? "",
      name: json['name'] ?? "",
      images: List<String>.from(json['images'] ?? []),
      description: json['description'] ?? "",
      rating: json['rating'] ?? 0,
      originalPrice: json['originalPrice'] ?? 0,
      sellingPrice: json['sellingPrice'] ?? 0,
      discountPercentage: (json['discountPercentage'] ?? 0).toDouble(),
      stock: json['stock'] ?? 0,
      tags: List<String>.from(json['tags'] ?? []),
      categoryId: json['categoryId'] != null
          ? CategoryId.fromJson(json['categoryId'])
          : null,
      status: json['status'] ?? true,
      createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt']) : null,
      v: json['__v'],
    );
  }
}

class CategoryId {
  final String id;
  final String name;

  CategoryId({required this.id, required this.name});

  factory CategoryId.fromJson(Map<String, dynamic> json) {
    return CategoryId(
      id: json['_id'] ?? json['id'] ?? "",
      name: json['name'] ?? "",
    );
  }
}
