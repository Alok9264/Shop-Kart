import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../../core/routes/app_pages.dart';
import '../controller/all_categories_controller.dart';

class AllCategories extends GetWidget<AllCategoriesController> {
  const AllCategories({super.key});

  @override
  Widget build(BuildContext context) {
    Color brandBlue = Color(0xFF0288D1);

    return Scaffold(
      backgroundColor: Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(
          "Categories",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
      ),

      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        if (controller.categoryList.isEmpty) {
          return Center(child: Text("No Categories Found"));
        }
        return RefreshIndicator(
          onRefresh: controller.getCategories,
          child: Padding(
            padding: EdgeInsets.all(16),
            child: GridView.builder(
              physics: AlwaysScrollableScrollPhysics(),
              itemCount: controller.categoryList.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 1,
              ),
              itemBuilder: (context, index) {
                final category = controller.categoryList[index];
                return InkWell(
                  borderRadius: BorderRadius.circular(15),
                  onTap: () {
                    Get.toNamed(
                      AppPages.singleCategory,
                      arguments: category.id,
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(15),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 12,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 50,
                          width: 50,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: brandBlue, width: 2),
                          ),
                          child: ClipOval(
                            child: Image.network(
                              category.image,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Icon(Icons.category, size: 30);
                              },
                            ),
                          ),
                        ),

                        SizedBox(height: 14),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            category.name,
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        );
      }),
    );
  }
}
