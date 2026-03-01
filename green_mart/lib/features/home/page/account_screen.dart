import 'package:flutter/material.dart';
import 'package:green_mart/core/style/colors.dart';
import 'package:green_mart/features/home/widgets/profil_item.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  //   @override
  //   State<AccountScreen> createState() => _searchAccountState();
  // }

  // class _searchAccountState extends State<AccountScreen> {
  //   final focusNode = FocusNode();
  //   String searchKey = ' ';
  //   @override
  //   void initState() {
  //     super.initState();
  //     focusNode.requestFocus();
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 35,
                    backgroundImage: NetworkImage(
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTmvkHIjGvl_SgvLcMHdD9Xh8nNKoRrd0meqg&s',
                    ),
                  ),
                  const SizedBox(width: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: const [
                          Text(
                            'Esraa Alaa',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 5),
                          Icon(
                            Icons.edit_outlined,
                            color: AppColors.primaryColor,
                            size: 20,
                          ),
                        ],
                      ),
                      const Text(
                        'ea8940011@gmail.com',
                        style: TextStyle(
                          color: AppColors.grayColor,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const Divider(thickness: 1, height: 1),

            // Menu
            profileItem(Icons.shopping_bag_outlined, "Orders", () {}),
            profileItem(Icons.person_outline, "My Details", () {}),
            profileItem(Icons.location_on_outlined, "Delivery Address", () {}),
            profileItem(Icons.credit_card, "Payment Methods", () {}),
            profileItem(Icons.local_offer_outlined, "Promo Code", () {}),
            profileItem(Icons.notifications_none, "Notifications", () {}),
            profileItem(Icons.help_outline, "Help", () {}),
            profileItem(Icons.info_outline, "About", () {}),

            const Spacer(),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Container(
                width: double.infinity,
                height: 65,
                decoration: BoxDecoration(
                  color: AppColors.backgroundColor,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: TextButton(
                  onPressed: () {},
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.logout, color: AppColors.primaryColor),
                      SizedBox(width: 15),
                      Text(
                        'Log Out',
                        style: TextStyle(
                          color: AppColors.primaryColor,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
