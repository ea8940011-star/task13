import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:green_mart/components/app_images.dart';
import 'package:green_mart/core/style/Colors.dart';
import 'package:green_mart/core/style/text_style.dart';
import 'package:green_mart/core/widgets/custom_text_form_feild.dart';
import 'package:green_mart/core/widgets/main_button.dart';
import 'package:green_mart/core/widgets/password_text_form_feild.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<SignUpScreen> {
  final formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: formKey,
              autovalidateMode: AutovalidateMode.onUnfocus,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SvgPicture.asset(AppImages.carrot2),
                  const SizedBox(height: 16),
                  Text('Sign Up', style: TextStyles.title),
                  const SizedBox(height: 16),
                  Text(
                    'Enter your Credentials to continue',
                    style: TextStyles.caption2.copyWith(
                      color: AppColors.grayColor,
                    ),
                  ),
                  const SizedBox(height: 36),
                  Text(
                    'Username',
                    style: TextStyles.caption2.copyWith(
                      color: AppColors.grayColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 7),
                  TextFormField(
                    decoration: InputDecoration(
                      hintText: 'Enter Your Username',
                    ),
                  ),

                  const SizedBox(height: 16),
                  Text(
                    'Email',
                    style: TextStyles.caption2.copyWith(
                      color: AppColors.grayColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 7),

                  CustomTextFormFeild(
                    prefixIcon: Icon(Icons.email),
                    keyboardType: TextInputType.emailAddress,
                    hintText: 'xxxxx@gmail.com',
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Password',
                    style: TextStyles.caption2.copyWith(
                      color: AppColors.grayColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 7),
                  PasswordTextFormFeild(hintText: '********'),
                  const SizedBox(height: 10),

                  const SizedBox(height: 16),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'By Continuing You agree to our',
                          style: TextStyles.caption1.copyWith(),
                        ),

                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: TextButton(
                            onPressed: () {},
                            child: Text(
                              ' Terms of Service    ',
                              style: TextStyles.caption1.copyWith(
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                        ),

                        TextSpan(
                          text: 'and',
                          style: TextStyles.caption1.copyWith(),
                        ),

                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: TextButton(
                            onPressed: () {},
                            child: Text(
                              '  privacy policy',
                              style: TextStyles.caption1.copyWith(
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),
                  MainButton(text: 'Sign Up', onPressed: () {}),
                  const SizedBox(height: 16),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: 'Already have an account?',
                          style: TextStyles.caption1.copyWith(),
                        ),

                        WidgetSpan(
                          alignment: PlaceholderAlignment.middle,
                          child: TextButton(
                            onPressed: () {},
                            child: Text(
                              'Sign Up',
                              style: TextStyles.caption1.copyWith(
                                color: AppColors.primaryColor,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
