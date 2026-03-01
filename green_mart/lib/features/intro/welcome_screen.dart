import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:green_mart/components/app_images.dart';
import 'package:green_mart/core/style/text_style.dart';
import 'package:green_mart/core/style/colors.dart';
import 'package:green_mart/core/widgets/main_button.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        top: false,

        child: Stack(
          children: [
            //image
            Image.asset(
              AppImages.welcome,
              width: double.infinity,
              height: double.infinity,
              fit: BoxFit.cover,
            ),
            //content
            Positioned(
              bottom: 70,
              left: 20,
              right: 20,
              child: Column(
                children: [
                  SvgPicture.asset(AppImages.carrot1),
                  SizedBox(height: 35),

                  Text(
                    'Welcome\nto Green Mart',
                    style: TextStyles.headline.copyWith(
                      color: AppColors.backgroundColor,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Get your groceries in as fast as one hour',
                    style: TextStyles.caption1.copyWith(
                      color: AppColors.backgroundColor,
                    ),
                  ),
                  SizedBox(height: 15),

                  MainButton(text: 'Get Started', onPressed: () {}),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
