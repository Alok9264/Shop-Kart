import 'package:get/get.dart';
import 'package:shop_kart/features/cart/allCartItems/data/model/all_cart_items_model.dart';
import '../../data/repo/all_cart_items_repo.dart';

class AllCartItemsController extends GetxController {
  final AllCartItemsRepo repository;

  AllCartItemsController(this.repository);

  var isLoading = false.obs;
  var cartList = <AllCartItemsModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    getCartItems();
  }

  Future<void> getCartItems() async {
    try {
      isLoading(true);
      final data = await repository.getCartItems();
      cartList.assignAll(data);
      print("Cart Length: ${cartList.length}");
    } catch (e) {
      cartList.clear();
    } finally {
      isLoading(false);
    }
  }

  int addTotalPrice() {
    int totalSellingPrice = 0;
    for (var item in cartList) {
      totalSellingPrice += item.productId.sellingPrice * item.quantity;
    }
    return totalSellingPrice;
  }

  Future<void> deleteCartItems() async {
    try {
      isLoading(true);
      bool result = await repository.deleteCartItems();
      if (result) {
        cartList.clear();
        Get.snackbar("Success", "Cart cleared successfully");
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<void> deleteSingleCartItem(dynamic cartItemId) async {
    try {
      isLoading(true);
      bool result = await repository.deleteSingleItems(cartItemId);
      if (result) {
        await getCartItems();
        Get.snackbar("Success", "Item removed from cart");

        print("Delete success : $result");
        print(
          "Cart Length: ${cartList.length}",
        );
      }
    } catch (e) {
      Get.snackbar("Error", e.toString());
    } finally {
      isLoading(false);
    }
  }
}
