class SingleProductModel {
  String id;
  String name;
  List<String> images;
  String description;
  int rating;
  int originalPrice;
  int sellingPrice;
  double discountPercentage;
  int stock;
  List<String> tags;
  CategoryId categoryId;
  bool status;
  DateTime createdAt;
  DateTime updatedAt;
  int v;

  SingleProductModel({
    required this.id,
    required this.name,
    required this.images,
    required this.description,
    required this.rating,
    required this.originalPrice,
    required this.sellingPrice,
    required this.discountPercentage,
    required this.stock,
    required this.tags,
    required this.categoryId,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory SingleProductModel.fromJson(Map<String, dynamic> json) =>
      SingleProductModel(
        id: json["_id"],
        name: json["name"],
        images: List<String>.from(json["images"].map((x) => x)),
        description: json["description"],
        rating: json["rating"],
        originalPrice: json["originalPrice"],
        sellingPrice: json["sellingPrice"],
        discountPercentage: json["discountPercentage"]?.toDouble(),
        stock: json["stock"],
        tags: List<String>.from(json["tags"].map((x) => x)),
        categoryId: CategoryId.fromJson(json["categoryId"]),
        status: json["status"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
    "_id": id,
    "name": name,
    "images": List<dynamic>.from(images.map((x) => x)),
    "description": description,
    "rating": rating,
    "originalPrice": originalPrice,
    "sellingPrice": sellingPrice,
    "discountPercentage": discountPercentage,
    "stock": stock,
    "tags": List<dynamic>.from(tags.map((x) => x)),
    "categoryId": categoryId.toJson(),
    "status": status,
    "createdAt": createdAt.toIso8601String(),
    "updatedAt": updatedAt.toIso8601String(),
    "__v": v,
  };
}

class CategoryId {
  String id;
  String name;

  CategoryId({required this.id, required this.name});

  factory CategoryId.fromJson(Map<String, dynamic> json) =>
      CategoryId(id: json["_id"], name: json["name"]);

  Map<String, dynamic> toJson() => {"_id": id, "name": name};
}
