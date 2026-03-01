import 'package:flutter/material.dart';
import 'package:green_mart/components/app_images.dart';
import 'package:green_mart/core/style/colors.dart';
import 'package:green_mart/core/widgets/custom_svg_picture.dart';
import 'package:green_mart/features/home/page/account_screen.dart';
import 'package:green_mart/features/home/page/card_screen.dart';
import 'package:green_mart/features/home/page/favourite_page_screen.dart';
import 'package:green_mart/features/home/page/home_screen.dart';
import 'package:green_mart/features/search/page/search_screen.dart';

class MainAppScreen extends StatefulWidget {
  const MainAppScreen({super.key});

  @override
  State<MainAppScreen> createState() => _MainAppScreenState();
}

class _MainAppScreenState extends State<MainAppScreen> {
  int currentIndex = 0;
  List<Widget> screens = [
    HomeScreen(),
    Center(child: SearchScreen()),
    Center(child: CardScreen()),
    Center(child: FavoritePage()),
    Center(child: AccountScreen()),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],
      floatingActionButton: IconButton(
        onPressed: () {},
        icon: Icon(Icons.search),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
      bottomNavigationBar: navBar(),
    );
  }

  Container navBar() {
    return Container(
      padding: const EdgeInsets.only(top: 10),
      decoration: BoxDecoration(
        color: AppColors.backgroundColor,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0xff555E58).withValues(alpha: .1),
            blurRadius: 10,
            offset: Offset(0, -5),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,

        // type: BottomNavigationBarType.fixed,
        // selectedItemColor: AppColors.primaryColor,
        // unselectedItemColor: AppColors.grayColor,

        // // showSelectedLabels: false,
        // // showUnselectedLabels: false,
        // backgroundColor: Colors.transparent,
        // selectedLabelStyle: TextStyles.caption1.copyWith(
        //   fontWeight: FontWeight.w600,
        //   height: 2,
        // ),
        // unselectedLabelStyle: TextStyles.caption1.copyWith(
        //   fontWeight: FontWeight.w600,
        // //   height: 2,
        // ),
        // elevation: 0,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: CustomSvgPicture(path: AppImages.store),

            activeIcon: CustomSvgPicture(
              path: AppImages.store,
              color: AppColors.primaryColor,
            ),
            label: 'Shop',
          ),

          BottomNavigationBarItem(
            icon: CustomSvgPicture(path: AppImages.explore),

            activeIcon: CustomSvgPicture(
              path: AppImages.explore,
              color: AppColors.primaryColor,
            ),
            label: 'Explore',
          ),
          BottomNavigationBarItem(
            icon: CustomSvgPicture(path: AppImages.vector),

            activeIcon: CustomSvgPicture(
              path: AppImages.vector,
              color: AppColors.primaryColor,
            ),
            label: 'Cart',
          ),
          BottomNavigationBarItem(
            icon: CustomSvgPicture(path: AppImages.heart),

            activeIcon: CustomSvgPicture(
              path: AppImages.heart,
              color: AppColors.primaryColor,
            ),
            label: 'Favourite',
          ),
          BottomNavigationBarItem(
            icon: CustomSvgPicture(path: AppImages.user),

            activeIcon: CustomSvgPicture(
              path: AppImages.user,
              color: AppColors.primaryColor,
            ),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}
