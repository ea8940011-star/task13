import 'package:flutter/material.dart';
import 'package:green_mart/components/app_images.dart';
import 'package:green_mart/core/functions/navigtion.dart';
import 'package:green_mart/core/style/Colors.dart';
import 'package:green_mart/core/widgets/custom_svg_picture.dart';
import 'package:green_mart/core/widgets/custom_text_form_feild.dart';
import 'package:green_mart/features/home/widgets/best_selling_builder.dart';
import 'package:green_mart/features/home/widgets/offers_builder.dart';
import 'package:green_mart/features/search/page/search_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: CustomSvgPicture(
          path: AppImages.logo,
          width: 250,
          color: AppColors.primaryColor,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            spacing: 20,
            children: [
              Hero(
                tag: 'search',
                child: Material(
                  color: Colors.transparent,
                  child: CustomTextFormFeild(
                    prefixIcon: Icon(Icons.search),
                    hintText: 'Search here',
                    readOnly: true,
                    onTap: () {
                      pushTo(context, SearchScreen());
                    },
                  ),
                ),
              ),
              OffersBuilder(),
              BestSellingBuilder(),
            ],
          ),
        ),
      ),
    );
  }
}
