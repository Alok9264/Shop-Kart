import 'dart:convert';

class AddAddressResponse {
  bool success;
  String message;
  AddAddressModel? address;

  AddAddressResponse({
    required this.success,
    required this.message,
    this.address,
  });

  factory AddAddressResponse.fromJson(Map<String, dynamic> json) {
    return AddAddressResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
      address: json['address'] != null
          ? AddAddressModel.fromJson(json['address'])
          : null,
    );
  }
}

class AddAddressModel {
  String userId;
  String name;
  String receiverName;
  String receiverMobileNo;
  String addressLine1;
  String? addressLine2;
  String? landmark;
  String city;
  String pincode;
  String tag;
  bool isDefault;
  String? id; // Maps to _id
  DateTime? createdAt;
  DateTime? updatedAt;
  int? v; // Maps to __v

  AddAddressModel({
    required this.userId,
    required this.name,
    required this.receiverName,
    required this.receiverMobileNo,
    required this.addressLine1,
    this.addressLine2,
    this.landmark,
    required this.city,
    required this.pincode,
    required this.tag,
    required this.isDefault,
    this.id,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory AddAddressModel.fromJson(Map<String, dynamic> json) {
    return AddAddressModel(
      userId: json['userId'] ?? '',
      name: json['name'] ?? '',
      receiverName: json['receiverName'] ?? '',
      receiverMobileNo: json['receiverMobileNo'] ?? '',
      addressLine1: json['addressLine1'] ?? '',
      addressLine2: json['addressLine2'],
      landmark: json['landmark'],
      city: json['city'] ?? '',
      pincode: json['pincode'] ?? '',
      tag: json['tag'] ?? '',
      isDefault: json['isDefault'] ?? false,
      id: json['_id'] ?? '',
      // Postman uses _id
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : DateTime.now(),
      v: json['__v'] ?? 0, // Postman uses __v
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'name': name,
      'receiverName': receiverName,
      'receiverMobileNo': receiverMobileNo,
      'addressLine1': addressLine1,
      'addressLine2': addressLine2,
      'landmark': landmark,
      'city': city,
      'pincode': pincode,
      'tag': tag,
      'isDefault': isDefault,
      // When sending back, you might need to check if your API expects '_id' or 'id'
    };
  }
}
