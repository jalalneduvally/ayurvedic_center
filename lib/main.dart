import 'package:ayurvedic_centre/features/splash/presentation/view/splash_screen.dart';
import 'package:ayurvedic_centre/general/utils/app_colors.dart';
import 'package:ayurvedic_centre/general/utils/app_details.dart';
import 'package:ayurvedic_centre/general/utils/app_fonts.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:toastification/toastification.dart';

import 'features/branch/presentation/provider/branch_provider.dart';
import 'features/login/presentation/provider/login_provider.dart';
import 'features/patient/presentation/provider/patient_provider.dart';
import 'features/treatment/presentation/provider/treatment_provider.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginProvider()),
        ChangeNotifierProvider(create: (_) => PatientProvider()),
        ChangeNotifierProvider(create: (_) => BranchProvider()),
        ChangeNotifierProvider(create: (_) => TreatmentProvider()),
      ],
      child: ToastificationWrapper(
        child: MaterialApp(
          title: AppDetails.appName,
          navigatorKey: navigatorKey,
          builder: (context, child) {
            return GestureDetector(
              onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
              child: child,
            );
          },
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.primary,
              primary: AppColors.primary,
              // set all the other colors here
            ),
            fontFamily: AppFonts.primaryFont,
            primaryColor: AppColors.primary,
            scaffoldBackgroundColor: AppColors.white,
            appBarTheme: AppBarTheme(
              backgroundColor: AppColors.white,
              surfaceTintColor: Colors.white,
              centerTitle: true,
              elevation: 0,
            ),
          ),
          home: const SplashScreen(),
          debugShowCheckedModeBanner: false,
        ),
      ),
    );
  }
}
