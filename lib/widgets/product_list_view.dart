import 'package:depi_4/widgets/product_grid_view.dart';
import 'package:flutter/material.dart';

import 'product_list_view_item.dart';
class ProductListView extends StatelessWidget {
  const ProductListView({super.key});

  @override
  Widget build(BuildContext context) {
    return SliverList.builder(
      itemCount: ProductGridView.productList.length,
      itemBuilder: (context, index) {
        return ProductListViewItem(
          productModel: ProductGridView.productList[index],
        );
      },
    );
  }
}
