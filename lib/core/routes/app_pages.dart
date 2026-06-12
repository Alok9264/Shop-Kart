import 'package:get/get_navigation/src/routes/get_route.dart';
import 'package:shop_kart/features/addAddress/binding/add_address_binding.dart';
import 'package:shop_kart/features/addAddress/presentation/page/add_address.dart';
import 'package:shop_kart/features/allAddresses/binding/all_address_binding.dart';
import 'package:shop_kart/features/allAddresses/presentation/page/all_address.dart';
import 'package:shop_kart/features/allProducts/binding/all_product_binding.dart';
import 'package:shop_kart/features/allProducts/presentation/page/all_product.dart';
import 'package:shop_kart/features/cart/addToCart/binding/add_to_cart_binding.dart';
import 'package:shop_kart/features/cart/addToCart/presentation/page/add_to_cart_page.dart';
import 'package:shop_kart/features/cart/allCartItems/binding/all_cart_items_binding.dart';
import 'package:shop_kart/features/cart/allCartItems/presentation/page/all_cart_items.dart';
import 'package:shop_kart/features/category/singleCategory/binding/single_category_binding.dart';
import 'package:shop_kart/features/category/singleCategory/presentation/page/single_category.dart';
import 'package:shop_kart/features/dashboard/binding/dashboard_binding.dart';
import 'package:shop_kart/features/dashboard/presentation/page/dashboard_page.dart';
import 'package:shop_kart/features/home/binding/home_binding.dart';
import 'package:shop_kart/features/home/presentation/page/home_page.dart';
import 'package:shop_kart/features/profile/binding/profile_binding.dart';
import 'package:shop_kart/features/profile/presentation/page/profile_page.dart';
import 'package:shop_kart/features/profile/updateProfile/binding/update_profile_binding.dart';
import 'package:shop_kart/features/profile/updateProfile/presentation/page/update_profile.dart';
import 'package:shop_kart/features/singleProduct/binding/single_porducat_binding.dart';
import 'package:shop_kart/features/singleProduct/presentation/page/single_product.dart';
import 'package:shop_kart/features/splash/presentation/page/splash_page.dart';
import '../../features/auth/login/binding/login_binding.dart';
import '../../features/auth/login/presentation/page/login_page.dart';
import '../../features/auth/otpVarification/binding/otp_varify_binding.dart';
import '../../features/auth/otpVarification/presentaion/page/otp_verify.dart';
import '../../features/auth/register/binding/register_binding.dart';
import '../../features/auth/register/presentation/page/register.dart';
import '../../features/category/allCategories/binding/all_categories_binding.dart';
import '../../features/splash/binding/spalsh_binding.dart';

class AppPages {
  static const splash = "/";
  static const login = "/login";
  static const dashboard = "/dashboard";
  static const home = "/home";
  static const updateProfile = "/updateProfile";
  static const register = "/register";
  static const verifyOTP = "/verifyOTP";

  static const singleProduct = "/singleProduct";
  static const singleCategory = "/singleCategory";

  static const addToCart = "/addToCart";
  static const allCartItems = "/allCartItems";

  static const addAddress = "/addAddress";
  static const allAddress = "/allAddress";
  static const allProducts = "/allProducts";

  static List<GetPage> pages = [
    GetPage(name: splash, page: () => SplashPage(), binding: SpalshBinding()),
    GetPage(name: login, page: () => LoginPage(), binding: LoginBinding()),
    GetPage(
      name: dashboard,
      page: () => DashboardPage(),
      bindings: [
        DashboardBinding(),
        HomeBinding(),
        AllCategoriesBinding(),
        AllCartItemsBinding(),
      ],
    ),
    GetPage(name: home, page: () => HomePage(), binding: HomeBinding()),
    GetPage(
      name: updateProfile,
      page: () => UpdateProfile(),
      binding: UpdateProfileBinding(),
    ),
    GetPage(name: register, page: () => Register(), binding: RegisterBinding()),
    GetPage(
      name: verifyOTP,
      page: () => OtpVerificationPage(),
      binding: OtpVarifyBinding(),
    ),
    GetPage(
      name: singleProduct,
      page: () => SingleProduct(),
      binding: SinglePorducatBinding(),
    ),
    GetPage(
      name: singleCategory,
      page: () => SingleCategory(),
      binding: SingleCategoryBinding(),
    ),
    GetPage(
      name: addToCart,
      page: () => AddToCartPage(),
      binding: AddToCartBinding(),
    ),
    GetPage(
      name: allCartItems,
      page: () => AllCartItems(),
      binding: AllCartItemsBinding(),
    ),
    GetPage(
      name: addAddress,
      page: () => AddAddress(),
      binding: AddAddressBinding(),
    ),
    GetPage(
      name: allAddress,
      page: () => AllAddress(),
      binding: AllAddressBinding(),
    ),
    GetPage(
      name: allProducts,
      page: () => AllProduct(),
      binding: AllProductBinding(),
    ),
  ];
}
