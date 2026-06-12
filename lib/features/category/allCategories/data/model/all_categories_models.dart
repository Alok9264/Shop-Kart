class CategoryModel {
  String id;
  String name;
  String image;
  bool status;
  DateTime createdAt;
  DateTime updatedAt;
  int v;

  CategoryModel({
    required this.id,
    required this.name,
    required this.image,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory CategoryModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return CategoryModel(
      id: json["_id"],
      name: json["name"],
      image: json["image"],
      status: json["status"],
      createdAt: DateTime.parse(
        json["createdAt"],
      ),
      updatedAt: DateTime.parse(
        json["updatedAt"],
      ),
      v: json["__v"],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "_id": id,
      "name": name,
      "image": image,
      "status": status,
      "createdAt":
      createdAt.toIso8601String(),
      "updatedAt":
      updatedAt.toIso8601String(),
      "__v": v,
    };
  }
}