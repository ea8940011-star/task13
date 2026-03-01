import 'package:flutter/material.dart';
import 'package:green_mart/core/style/quantity_botton.dart';

class CardBuilder extends StatelessWidget {
  final dynamic model;
  const CardBuilder({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        children: [
          Image.network(
            model.image,
            width: 70,
            height: 70,
            fit: BoxFit.contain,
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      model.name,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Icon(Icons.close, color: Colors.grey, size: 20),
                  ],
                ),
                Text(
                  "${model.weight}, Price",
                  style: const TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 15),
                Row(
                  children: [
                    quantityBotton(icon: Icons.remove, color: Colors.grey),
                    const SizedBox(width: 15),
                    const Text(
                      "1",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 15),
                    quantityBotton(
                      icon: Icons.add,
                      color: const Color(0xFF53B175),
                    ),
                    const Spacer(),
                    Text(
                      "\$${model.price}",
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
