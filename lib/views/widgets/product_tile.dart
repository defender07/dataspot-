import 'package:flutter/material.dart';
import '../../models/product_model.dart';

class ProductTile extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;

  const ProductTile({super.key, required this.product, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Image.network(product.thumbnail, width: 50, height: 50),
      title: Text(product.title),
      subtitle: Text('₹${product.price} | Rating: ${product.rating}'),
      onTap: onTap,
    );
  }
}
