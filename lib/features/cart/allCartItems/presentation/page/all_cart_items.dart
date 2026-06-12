import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shop_kart/features/cart/allCartItems/presentation/controller/all_cart_items_controller.dart';

class AllCartItems extends GetWidget<AllCartItemsController> {
  const AllCartItems({super.key});

  @override
  Widget build(BuildContext context) {
    const Color brandBlue = Color(0xFF0288D1);

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF29B6F6), brandBlue],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        toolbarHeight: Get.size.height * .1,
        title: Text("My Cart"),
        actions: [
          Padding(
            padding: EdgeInsets.all(8.0).copyWith(right: 15),
            child: Row(
              children: [
                TextButton.icon(
                  onPressed: () {
                    _showDeleteCartDialog();
                  },
                  label: Text("Clear Cart"),
                  icon: Icon(Icons.delete_forever_rounded, color: Colors.red),
                  style: TextButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value) {
          return Center(child: CircularProgressIndicator());
        }
        if (controller.cartList.isEmpty) {
          return Center(child: Text("Cart is empty"));
        }
        return RefreshIndicator(
          onRefresh: () async {
            await controller.getCartItems();
          },
          child: ListView.builder(
            padding: EdgeInsets.all(15),
            itemCount: controller.cartList.length,
            itemBuilder: (context, index) {
              final cart = controller.cartList[index];
              return Container(
                margin: EdgeInsets.only(bottom: 15),
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Row(
                  children: [
                    cart.productId.images[0].isNotEmpty
                        ? ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image.network(
                        cart.productId.images[0],
                        width: Get.size.width * .25,
                        height: Get.size.height * .11,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.image_not_supported,
                            size: Get.size.height * .125,
                          );
                        },
                      ),
                    )
                        : Icon(Icons.image_not_supported),

                    SizedBox(width: 15),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          cart.productId.name,
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),

                        Text(
                          "₹${cart.productId.sellingPrice}",
                          style: TextStyle(
                            fontSize: 18,
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 8),

                        Text("Quantity : ${cart.quantity}"),
                      ],
                    ),

                    Spacer(),

                    Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () {
                            _showDeleteSingleItemDialog(cart.productId.id);
                          },
                          icon: Icon(
                            Icons.delete_forever_rounded,
                            color: Colors.red,
                          ),
                        ),
                        SizedBox(height: 8),

                        SizedBox(height: 8),

                        TextButton(
                          onPressed: () {},
                          child: Text(
                            "View Product",
                            style: TextStyle(color: Colors.blue, fontSize: 12),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        );
      }),

      bottomNavigationBar: Container(
        margin: EdgeInsets.only(bottom: 58),
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
        ),
        child: Row(
          children: [
            Obx(
                  () =>
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Total Amount",
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),

                      Text(
                        "₹${controller.addTotalPrice()}",
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
            ),

            Spacer(),

            SizedBox(
              height: Get.height * .06,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(
                  Icons.shopping_bag_outlined,
                  color: Colors.white,
                  size: 18,
                ),
                label: Text(
                  "Place Order",
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(color: Colors.white),
                ),

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      extendBody: true,
    );
  }

  //Delete All Cart Items......................................................
  Future<void> _showDeleteCartDialog() async {
    Get.defaultDialog(
      title: "Clear Cart",
      middleText: "Are you sure you want to remove all items from your cart?",
      textCancel: "Cancel",
      textConfirm: "Delete",
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      onConfirm: () async {
        Get.back();
        await controller.deleteCartItems();
      },
    );
  }

  //Delete Single Cart Items...................................................
  Future<void> _showDeleteSingleItemDialog(dynamic cartItemId) async {
    Get.defaultDialog(
      title: "Remove Item",
      middleText: "Do you want to remove this item from the cart?",
      textCancel: "Cancel",
      textConfirm: "Delete",
      confirmTextColor: Colors.white,
      onConfirm: () async {
        Get.back();
        await controller.deleteSingleCartItem(cartItemId);
      },
    );
  }
}
