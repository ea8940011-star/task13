import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:green_mart/components/app_images.dart';
import 'package:green_mart/core/style/colors.dart';
import 'package:green_mart/core/functions/navigtion.dart';
import 'package:green_mart/features/home/main/main_app_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 3), () {
      pushReplacement(context, MainAppScreen());
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // initState();
    return Scaffold(
      backgroundColor: AppColors.primaryColor,
      body: Center(child: SvgPicture.asset(AppImages.logo, width: 250)),
    );
  }
}
