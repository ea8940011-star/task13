import 'package:flutter/material.dart';
import 'package:green_mart/core/widgets/custom_text_form_feild.dart';
import 'package:green_mart/features/home/data/product_model.dart';
import 'package:green_mart/features/search/widgets/filter_grid_view.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final focusNode = FocusNode();
  String searchKey = ' ';
  @override
  void initState() {
    super.initState();
    focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 0,
        title: Hero(
          tag: 'search',
          child: Material(
            color: Colors.transparent,
            child: CustomTextFormFeild(
              prefixIcon: Icon(Icons.search),
              hintText: 'search here',
              focusNode: focusNode,
              onChange: (value) {
                setState(() {
                  searchKey = value;
                });
                print(searchKey);
              },
            ),
          ),
        ),
        actions: [SizedBox(width: 20)],
      ),
      body: FilterGridView(products: getProductsByName(searchKey)),
    );
  }
}

List<ProductModel> getProductsByName(String searchKey) {
  return allProducts
      .where((product) => product.name.toLowerCase().contains(searchKey))
      .toList();

  //   List<ProductModel> filteredProducts = [];

  //   for (var produt in allProducts) {
  //     if (produt.name.toLowerCase().contains(searchKey)) {
  //       filteredProducts.add(produt);
  //     }
  //   }
  //   return filteredProducts;
}
