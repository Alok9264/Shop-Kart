class SingleCategoryModel {
  String id;
  String name;
  String image;
  bool status;
  DateTime createdAt;
  DateTime updatedAt;
  int v;

  SingleCategoryModel({
    required this.id,
    required this.name,
    required this.image,
    required this.status,
    required this.createdAt,
    required this.updatedAt,
    required this.v,
  });

  factory SingleCategoryModel.fromJson(
      Map<String, dynamic> json,
      ) {
    return SingleCategoryModel(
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
}