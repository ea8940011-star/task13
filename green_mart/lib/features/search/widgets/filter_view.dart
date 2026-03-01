import 'package:flutter/material.dart';
import 'package:green_mart/features/home/data/product_model.dart';
import 'package:green_mart/features/home/widgets/favourit_builder.dart';

class FilterView extends StatelessWidget {
  const FilterView({super.key, required this.product});
  final List<ProductModel> product;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 0,
        childAspectRatio: .6,
        mainAxisExtent: 270,
      ),
      itemBuilder: (context, index) {
        return favouritBuilder(model: product[index]);
      },
      itemCount: product.length,
    );
  }
}
