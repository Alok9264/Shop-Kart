import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shop_kart/features/addAddress/presentation/controller/add_address_controller.dart';

class AddAddress extends GetWidget<AddAddressController> {
  const AddAddress({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        centerTitle: true,
        title: Text(
          "Add Address",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),

      body: Obx(() {
        return Stack(
          children: [
            SingleChildScrollView(
              physics: BouncingScrollPhysics(),
              padding: EdgeInsets.all(18),
              child: Container(
                padding: EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      offset: Offset(0, 4),
                    ),
                  ],
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Delivery Address",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),

                    Text(
                      "Fill in the details below to save your address.",
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 14,
                      ),
                    ),
                    SizedBox(height: 25),

                    _buildTextField(
                      controller.nameController,
                      "Address Name (e.g. Home)",
                      icon: Icons.home_outlined,
                    ),

                    _buildTextField(
                      controller.receiverNameController,
                      "Receiver Name",
                      icon: Icons.person_outline,
                    ),

                    _buildTextField(
                      controller.phoneController,
                      "Mobile Number",
                      keyboardType: TextInputType.phone,
                      icon: Icons.phone_outlined,
                    ),

                    _buildTextField(
                      controller.line1Controller,
                      "Address Line 1",
                      icon: Icons.location_on_outlined,
                    ),

                    _buildTextField(
                      controller.line2Controller,
                      "Address Line 2 (Optional)",
                      icon: Icons.location_city_outlined,
                    ),

                    _buildTextField(
                      controller.landmarkController,
                      "Landmark (Optional)",
                      icon: Icons.place_outlined,
                    ),

                    Row(
                      children: [
                        Expanded(
                          child: _buildTextField(
                            controller.cityController,
                            "City",
                            icon: Icons.location_city,
                          ),
                        ),
                        SizedBox(width: 12),

                        Expanded(
                          child: _buildTextField(
                            controller.pincodeController,
                            "Pincode",
                            keyboardType: TextInputType.number,
                            icon: Icons.pin_drop_outlined,
                          ),
                        ),
                      ],
                    ),

                    _buildTextField(
                      controller.tagController,
                      "Tag (Home/Work)",
                      icon: Icons.label_outline,
                    ),
                    SizedBox(height: 10),

                    Container(
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: CheckboxListTile(
                        contentPadding: EdgeInsets.symmetric(horizontal: 12),
                        activeColor: Colors.black,
                        title: Text("Set as Default Address"),
                        value: controller.isDefault.value,
                        onChanged: (val) {
                          controller.isDefault.value = val ?? false;
                        },
                      ),
                    ),

                    SizedBox(height: 30),

                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: controller.isLoading.value
                            ? null
                            : () {
                                controller.submitAddress();
                              },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: controller.isLoading.value
                            ? SizedBox(
                                height: 22,
                                width: 22,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Text(
                                "Save Address",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            if (controller.isLoading.value)
              Container(
                color: Colors.black12,
                child: Center(child: CircularProgressIndicator()),
              ),
          ],
        );
      }),
    );
  }

  Widget _buildTextField(
    TextEditingController textController,
    String label, {
    TextInputType? keyboardType,
    IconData? icon,
  }) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: textController,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: icon != null ? Icon(icon) : null,
          filled: true,
          fillColor: Colors.grey.shade50,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 18),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: BorderSide(color: Colors.black, width: 1.2),
          ),
        ),
      ),
    );
  }
}
