class AllAddressModel {
  final String id;
  final String name;
  final String receiverName;
  final String receiverMobileNo;
  final String addressLine1;
  final String addressLine2;
  final String landmark;
  final String city;
  final String pincode;
  final String tag;
  final bool isDefault;

  AllAddressModel({
    required this.id,
    required this.name,
    required this.receiverName,
    required this.receiverMobileNo,
    required this.addressLine1,
    required this.addressLine2,
    required this.landmark,
    required this.city,
    required this.pincode,
    required this.tag,
    required this.isDefault,
  });

  factory AllAddressModel.fromJson(Map<String, dynamic> json) {
    return AllAddressModel(
      id: json['_id'] ?? "",
      name: json['name'] ?? "",
      receiverName: json['receiverName'] ?? "",
      receiverMobileNo: json['receiverMobileNo'] ?? "",
      addressLine1: json['addressLine1'] ?? "",
      addressLine2: json['addressLine2'] ?? "",
      landmark: json['landmark'] ?? "",
      city: json['city'] ?? "",
      pincode: json['pincode'] ?? "",
      tag: json['tag'] ?? "Home",
      isDefault: json['isDefault'] ?? false,
    );
  }
}
