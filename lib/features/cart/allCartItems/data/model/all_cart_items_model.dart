class AllCartItemsModel {

  String id;
  int quantity;
  Product productId;

  AllCartItemsModel({
    required this.id,
    required this.quantity,
    required this.productId,
  });

  factory AllCartItemsModel.fromJson(
      Map<String, dynamic> json,
      ) {

    return AllCartItemsModel(

      id: json['_id'],

      quantity: json['quantity'],

      productId: Product.fromJson(
        json['productId'],
      ),
    );
  }
}

class Product {

  String id;
  String name;
  List<String> images;
  int sellingPrice;

  Product({
    required this.id,
    required this.name,
    required this.images,
    required this.sellingPrice,
  });

  factory Product.fromJson(
      Map<String, dynamic> json,
      ) {

    return Product(

      id: json['_id'],

      name: json['name'],

      images: List<String>.from(
        json['images'],
      ),

      sellingPrice:
      json['sellingPrice'],
    );
  }
}