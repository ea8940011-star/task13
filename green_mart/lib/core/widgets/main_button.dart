import 'package:flutter/material.dart';

class MainButton extends StatelessWidget {
  const MainButton({super.key, required this.text, required this.onPressed});
  final String text;
  final Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: () {}, child: Text('Get started'));
  }
}

      //       Padding(
      //         padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      //         child: Container(
      //           width: double.infinity,
      //           height: 60,
      //           decoration: BoxDecoration(
      //             color: const Color(0xFFF2F3F2),
      //             borderRadius: BorderRadius.circular(15),
      //           ),
      //           child: TextButton.icon(
      //             onPressed: () {},
      //             icon: const Icon(Icons.logout, color: Color(0xFF53B175)),
      //             label: const Text(
      //               'Log Out',
      //               style: TextStyle(
      //                 color: Color(0xFF53B175),
      //                 fontSize: 18,
      //                 fontWeight: FontWeight.bold,
      //               ),
      //             ),
      //           ),
      //         ),
      //       ),
      //       const SizedBox(height: 10),
      //     ],
      //   ),
      // ),