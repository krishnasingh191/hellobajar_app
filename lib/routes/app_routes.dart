import 'package:flutter/material.dart';
import 'package:hellobajar/screens/main/home/advancedsearch_screen.dart';
import 'package:hellobajar/screens/main_shell.dart';
import 'package:hellobajar/screens/auth/login_screen.dart';
import 'package:hellobajar/screens/products/product_detail_screen.dart';
import 'package:hellobajar/screens/main/cart/cart_screen.dart';
import 'package:hellobajar/screens/main/profile/profile_screen.dart';
import 'package:hellobajar/screens/order/orders_screen.dart';
import 'package:hellobajar/screens/auth/register_screen.dart';
import 'package:hellobajar/screens/auth/verify_otp_screen.dart';
import 'package:hellobajar/screens/auth/forgot_password_screen.dart';
import 'package:hellobajar/screens/auth/reset_password_screen.dart';
import 'package:hellobajar/screens/products/category_products_screen.dart';
import 'package:hellobajar/screens/search/search_screen.dart';
import 'package:hellobajar/screens/order/order_detail_screen.dart';
import 'package:hellobajar/screens/main/profile/edit_profile_screen.dart';
import 'package:hellobajar/screens/main/profile/change_password_screen.dart';


class AppRoutes {
  static Map<String, WidgetBuilder> routes = {
    '/mainshellscreen': (_) => const MainShellScreen(),
    '/login': (_) => const LoginScreen(),
    '/product-detail': (_) => const ProductDetailScreen(),
    '/cart': (_) => const CartScreen(),
    '/profile': (_) => const ProfileScreen(),
    '/orders': (_) => const OrdersScreen(),
    '/order-detail': (_) => const OrderDetailScreen(),
    '/register': (_) => const RegisterScreen(),
    '/verify-otp': (_) => const VerifyOtpScreen(),
    '/forgot-password': (_) => const ForgotPasswordScreen(),
    '/reset-password': (_) => const ResetPasswordScreen(),
    '/category-products': (_) => const CategoryProductsScreen(),
    '/search': (_) => const SearchScreen(),
    '/edit-profile': (_) => const EditProfileScreen(),
    '/change-password': (_) => const ChangePasswordScreen(),
    '/advanced-search': (_) => const AdvancedSearchScreen(), 
  };
}

