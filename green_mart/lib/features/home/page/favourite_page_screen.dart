// import 'package:flutter/material.dart';
// import 'package:green_mart/core/style/Colors.dart';
// import 'package:green_mart/features/home/data/product_model.dart';
// import 'package:green_mart/features/home/widgets/favourit_builder.dart';

// class FavoritePage extends StatelessWidget {
//   const FavoritePage({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.backgroundColor,
//       appBar: AppBar(
//         title: const Text(
//           "Favourite",
//           style: TextStyle(
//             color: AppColors.textColor,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//         centerTitle: true,
//         backgroundColor: AppColors.backgroundColor,
//         elevation: 0.5,
//       ),
//       body: Column(
//         children: [
//           Expanded(child: FavouritBuilder()),
//           Padding(
//             padding: const EdgeInsets.all(20),

//             child: ElevatedButton(
//               onPressed: () {},
//               style: ElevatedButton.styleFrom(
//                 minimumSize: const Size(double.infinity, 55),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(18),
//                 ),
//                 elevation: 0,
//               ),
//               child: const Text(
//                 "Add All To Cart",
//                 style: TextStyle(
//                   fontSize: 18,
//                   color: AppColors.backgroundColor,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// List<ProductModel> getProductsByName(String searchKey) {
//   return favourite
//       .where((product) => product.name.toLowerCase().contains(searchKey))
//       .toList();
// }

// import 'package:flutter/material.dart';

// class FavoritePage extends StatelessWidget {
//   final dynamic model;
//   const FavoritePage({super.key, this.model});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(20),
//       child: Row(
//         children: [
//           Image.network(
//             model.image,
//             width: 70,
//             height: 70,
//             fit: BoxFit.contain,
//           ),
//           const SizedBox(width: 20),

//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Text(
//                       model.name,
//                       style: const TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const Icon(
//                       Icons.close,
//                       color: Colors.grey,
//                       size: 20,
//                     ), // زر الحذف X
//                   ],
//                 ),

//                 Text(
//                   "${model.weight}, Price",
//                   style: const TextStyle(color: Colors.grey, fontSize: 14),
//                 ),
//                 const SizedBox(height: 15),

//                 Row(
//                   children: [
//                     buildQuantityBtn(Icons.remove, Colors.grey),
//                     const Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 15),
//                       child: Text(
//                         "1",
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                     buildQuantityBtn(Icons.add, const Color(0xFF53B175)),

//                     const Spacer(),
//                     Text(
//                       "\$${model.price}",
//                       style: const TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget buildQuantityBtn(IconData icon, Color color) {
//     return Container(
//       padding: const EdgeInsets.all(5),
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey.shade300),
//         borderRadius: BorderRadius.circular(12),
//       ),
//       child: Icon(icon, color: color, size: 25),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:green_mart/features/home/data/product_model.dart';

// class FavoritePage extends StatelessWidget {
//   final dynamic model;
//   const FavoritePage({super.key, this.model});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: AppBar(
//         title: const Text(
//           "My Cart",
//           style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.white,
//         elevation: 0.5,
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: ListView.separated(
//               itemCount: itemsCard.length, // تأكدي إن itemsCard متعرفة عندك
//               separatorBuilder: (context, index) =>
//                   const Divider(color: Color(0xFFE2E2E2)),
//               itemBuilder: (context, index) {
//                 // هنا بننادي على الـ Widget اللي صلحناه فوق
//                 return FavoritePage(model: itemsCard[index]);
//               },
//             ),
//           ),

//           // زرار Checkout اللي تحت
//           Padding(
//             padding: const EdgeInsets.all(20),
//             child: ElevatedButton(
//               onPressed: () {},
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFF53B175),
//                 minimumSize: const Size(double.infinity, 65),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(18),
//                 ),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const SizedBox(width: 50),
//                   const Text(
//                     "Go to Checkout",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 8,
//                       vertical: 2,
//                     ),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF489E67),
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                     child: const Text(
//                       "\$12.96",
//                       style: TextStyle(color: Colors.white, fontSize: 12),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// // }
// // import 'package:flutter/material.dart';
// // import 'package:green_mart/features/home/data/product_model.dart';
// // import 'package:green_mart/features/home/widgets/favourit_builder.dart';

// // class FavoritePage extends StatelessWidget {
// //   final dynamic model; // بياخد بيانات المنتج
// //   const FavoritePage({super.key, this.model});

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(
// //         title: const Text(
// //           "My Cart",
// //           style: TextStyle(fontWeight: FontWeight.bold),
// //         ),
// //         centerTitle: true,
// //         backgroundColor: Colors.white,
// //         elevation: 0.5,
// //       ),
// //       body: Column(
// //         children: [
// //           Expanded(
// //             child: ListView.separated(
// //               itemCount: favourite.length,
// //               padding: const EdgeInsets.symmetric(vertical: 10),
// //               separatorBuilder: (context, index) =>
// //                   const Divider(color: Color(0xFFE2E2E2)),
// //               itemBuilder: (context, index) {
// //                 return favouritBuilder(model: favourite[index]);
// //               },
// //             ),
// //           ),

// //           Padding(
// //             // padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
// //              padding: const EdgeInsets.all(20),
// //             child: Row(
// //               children: [
// //                 // صورة المنتج
// //                 Image.network(
// //                   model.image,
// //                   width: 60,
// //                   height: 60,
// //                   fit: BoxFit.contain,
// //                 ),
// //                 const SizedBox(width: 20),
// //                 // بيانات المنتج (اسم وحجم)
// //                 Expanded(
// //                   child: Column(
// //                     crossAxisAlignment: CrossAxisAlignment.start,
// //                     children: [
// //                       Text(
// //                         model.name,
// //                         style: const TextStyle(
// //                           fontWeight: FontWeight.bold,
// //                           fontSize: 16,
// //                         ),
// //                       ),
// //                       Text(
// //                         "${model.weight}, Price",
// //                         style: const TextStyle(
// //                           color: Colors.grey,
// //                           fontSize: 14,
// //                         ),
// //                       ),
// //                     ],
// //                   ),
// //                 ),
// //                 // السعر والسهم (زي الصورة التانية بالظبط)
// //                 Row(
// //                   children: [
// //                     Text(
// //                       "\$${model.price}",
// //                       style: const TextStyle(
// //                         fontWeight: FontWeight.bold,
// //                         fontSize: 16,
// //                       ),
// //                     ),
// //                     const SizedBox(width: 10),
// //                     const Icon(Icons.arrow_forward_ios, size: 16),
// //                   ],
// //                 ),
// //               ],
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:green_mart/core/style/colors.dart';
import 'package:green_mart/features/home/data/product_model.dart';
import 'package:green_mart/features/home/widgets/favourit_builder.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Favourite",
          style: TextStyle(
            color: AppColors.textColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColors.backgroundColor,
        elevation: 0.5,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              itemCount: itemsCard.length,

              padding: const EdgeInsets.symmetric(vertical: 10),
              separatorBuilder: (context, index) =>
                  const Divider(color: AppColors.backgroundColor, height: 1),
              itemBuilder: (context, index) {
                return favouritBuilder(model: itemsCard[index]);
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryColor,
                minimumSize: const Size(double.infinity, 55),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: const Text(
                "Add All To Cart",
                style: TextStyle(
                  color: AppColors.backgroundColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
