import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shop_kart/features/profile/updateProfile/presentation/controller/update_profile_controller.dart';

class UpdateProfile extends GetView<UpdateProfileController> {
  const UpdateProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit Profile")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20.0),
        child: Column(
          children: [
            Text(controller.argumentsEmail.value),

            //Image Picker......................................................
            Center(
              child: Stack(
                children: [
                  Obx(
                        () => CircleAvatar(
                      radius: 60,
                      backgroundColor: Colors.grey[200],
                      backgroundImage: controller.selectedImage.value.isNotEmpty
                          ? FileImage(File(controller.selectedImage.value))
                          : null,
                      child: controller.selectedImage.value.isEmpty
                          ? Icon(Icons.person, size: 60, color: Colors.grey)
                          : null,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: InkWell(
                      onTap: () => controller.pickImage(),
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: Colors.blue,
                        child: Icon(
                          Icons.camera_alt,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30),

            TextField(
              controller: controller.nameController,
              decoration: InputDecoration(labelText: "Full Name"),
            ),
            SizedBox(height: 20),

            TextField(
              controller: controller.phoneController,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(labelText: "Phone Number"),
            ),
            SizedBox(height: 40),

            Obx(
                  () => SizedBox(
                width: double.infinity,
                height: 50,
                child: controller.isLoading.value
                    ? Center(child: CircularProgressIndicator())
                    : ElevatedButton(
                  onPressed: () => controller.updateProfile(),
                  child: Text("Update"),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
