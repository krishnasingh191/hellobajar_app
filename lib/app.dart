import 'package:flutter/material.dart';
import 'package:hellobajar/providers/userprofile_provider.dart';
import 'package:hellobajar/providers/vendor_list_provider.dart';
import 'package:hellobajar/routes/app_routes.dart';
import 'package:hellobajar/screens/splash/splash_screen.dart';
import 'package:provider/provider.dart';
import 'package:hellobajar/providers/auth_provider.dart';
import 'package:hellobajar/providers/home_provider.dart';
import 'package:hellobajar/providers/product_provider.dart';
import 'package:hellobajar/providers/cart_provider.dart';
import 'package:hellobajar/providers/order_provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()..checkAuthStatus()),
        ChangeNotifierProvider(create: (_) => HomeProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        ChangeNotifierProvider(create: (_) => CartProvider()),
        ChangeNotifierProvider(create: (_) => OrderProvider()),
        ChangeNotifierProvider(create: (__) => UserProfileProvider()),
        ChangeNotifierProvider(create: (___) => VendorProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: const SplashScreen(),
        routes: AppRoutes.routes,
      ),
    );
  }
}


