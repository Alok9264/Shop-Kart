import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/single_category_controller.dart';

class SingleCategory extends GetWidget<SingleCategoryController> {
   const SingleCategory({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Category"),),
      body: Obx(() {
        if (controller.isLoading.value) {
          return  Center(child: CircularProgressIndicator());
        }
        final category = controller.category.value;
        if (category == null) {
          return  Center(child: Text("No Data Found"));
        }
        return SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(
                height: Get.size.height*.2,
                width: double.infinity,
                child: Image.network(category.image, fit: BoxFit.cover),
              ),
              Padding(
                padding:  EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      category.name,
                      style:  TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                     SizedBox(height: 12),

                    Row(
                      children: [
                        Container(
                          padding:  EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.green,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            category.status ? "Active" : "Inactive",
                            style:  TextStyle(color: Colors.white),
                          ),
                        ),
                      ],
                    ),
                     SizedBox(height: 20),

                    Text(
                      "Category ID",
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                    Text(category.id),
                  ],
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
