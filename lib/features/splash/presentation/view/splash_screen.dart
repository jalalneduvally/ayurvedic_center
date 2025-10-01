import 'package:ayurvedic_centre/features/login/presentation/provider/login_provider.dart';
import 'package:ayurvedic_centre/features/login/presentation/view/login_screen.dart';
import 'package:ayurvedic_centre/features/patient/presentation/view/patient_list_screen.dart';
import 'package:ayurvedic_centre/general/services/easy_navigator.dart';
import 'package:ayurvedic_centre/general/utils/app_icons.dart';
import 'package:ayurvedic_centre/general/utils/app_images.dart';
import 'package:ayurvedic_centre/general/widgets/logo_rotate.dart';
import 'package:flutter/material.dart';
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
    Future.delayed(const Duration(milliseconds: 2500), () {
      _checkAuthStatus();
    });
  }

  Future<void> _checkAuthStatus() async {
    final loginProvider = context.read<LoginProvider>();
    final isAuthenticated = await loginProvider.checkAuthStatus();

    if (mounted) {
      if (isAuthenticated) {
        EasyNavigator.pushReplacement(
          context: context,
          page: const PatientListScreen(),
        );
      } else {
        EasyNavigator.pushReplacement(
          context: context,
          page: const LoginScreen(),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(AppImages.splashBanner),
          VerticalAxisRotatingImage(
            imagePath: AppIcons.appLogo,
            width: 134,
            height: 142,
          ),
        ],
      ),
    );
  }
}
