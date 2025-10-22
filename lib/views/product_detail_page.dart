import 'package:flutter/material.dart';
import '../models/product_model.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;
  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(product.thumbnail, height: 200),
            const SizedBox(height: 16),
            Text(product.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text('Category: ${product.category}'),
            Text('Brand: ${product.brand}'),
            Text('Price: ₹${product.price} (-${product.discountPercentage}%)'),
            Text('Stock: ${product.stock}'),
            Text('Rating: ${product.rating}'),
            Text('Availability: ${product.availabilityStatus}'),
            Text('Warranty: ${product.warrantyInformation}'),
            Text('Shipping: ${product.shippingInformation}'),
            const SizedBox(height: 16),
            const Text('Dimensions:', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('Width: ${product.dimensions.width}, Height: ${product.dimensions.height}, Depth: ${product.dimensions.depth}'),
            const SizedBox(height: 16),
            const Text('Reviews:', style: TextStyle(fontWeight: FontWeight.bold)),
            ...product.reviews.map((r) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4),
              child: Text('${r.reviewerName} (${r.rating}): ${r.comment}'),
            )),
          ],
        ),
      ),
    );
  }
}
