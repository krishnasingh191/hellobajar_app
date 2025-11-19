import 'package:flutter/material.dart';
import 'package:hellobajar/core/constants/app_constants.dart';
import 'package:hellobajar/providers/auth_provider.dart';
import 'package:provider/provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigate();
  }


  Future<void> _navigate() async {
  try {
    final authProvider = context.read<AuthProvider>();
    await authProvider.checkAuthStatus(); //  wait for it to complete
    
    if (!mounted) return;
    
    Navigator.pushReplacementNamed(context, '/mainshellscreen');
  } catch (e) {
    if (!mounted) return;
    Navigator.pushReplacementNamed(context, '/mainshellscreen');
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          AppConstants.appsplashLogo,
          height: MediaQuery.of(context).size.height * 0.2,
        ),
      ),
    );
  }
}