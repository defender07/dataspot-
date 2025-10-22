import 'package:hive/hive.dart';
part 'product_model.g.dart';

@HiveType(typeId: 0)
class Product extends HiveObject {
  @HiveField(0) final int id;
  @HiveField(1) final String title;
  @HiveField(2) final String description;
  @HiveField(3) final String category;
  @HiveField(4) final num price;
  @HiveField(5) final num discountPercentage;
  @HiveField(6) final num rating;
  @HiveField(7) final int stock;
  @HiveField(8) final List<String> tags;
  @HiveField(9) final String brand;
  @HiveField(10) final String sku;
  @HiveField(11) final num weight;
  @HiveField(12) final Dimensions dimensions;
  @HiveField(13) final String warrantyInformation;
  @HiveField(14) final String shippingInformation;
  @HiveField(15) final String availabilityStatus;
  @HiveField(16) final List<Review> reviews;
  @HiveField(17) final String thumbnail;

  Product({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discountPercentage,
    required this.rating,
    required this.stock,
    required this.tags,
    required this.brand,
    required this.sku,
    required this.weight,
    required this.dimensions,
    required this.warrantyInformation,
    required this.shippingInformation,
    required this.availabilityStatus,
    required this.reviews,
    required this.thumbnail,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'],
    title: json['title'],
    description: json['description'],
    category: json['category'],
    price: json['price'],
    discountPercentage: json['discountPercentage'],
    rating: json['rating'],
    stock: json['stock'],
    tags: List<String>.from(json['tags']),
    brand: json['brand'],
    sku: json['sku'],
    weight: json['weight'],
    dimensions: Dimensions.fromJson(json['dimensions']),
    warrantyInformation: json['warrantyInformation'],
    shippingInformation: json['shippingInformation'],
    availabilityStatus: json['availabilityStatus'],
    reviews: (json['reviews'] as List)
        .map((r) => Review.fromJson(r))
        .toList(),
    thumbnail: json['thumbnail'] ?? '',
  );
}

@HiveType(typeId: 1)
class Dimensions extends HiveObject {
  @HiveField(0) final double width;
  @HiveField(1) final double height;
  @HiveField(2) final double depth;

  Dimensions({required this.width, required this.height, required this.depth});

  factory Dimensions.fromJson(Map<String, dynamic> json) => Dimensions(
    width: (json['width'] as num).toDouble(),
    height: (json['height'] as num).toDouble(),
    depth: (json['depth'] as num).toDouble(),
  );
}

@HiveType(typeId: 2)
class Review extends HiveObject {
  @HiveField(0) final num rating;
  @HiveField(1) final String comment;
  @HiveField(2) final String date;
  @HiveField(3) final String reviewerName;
  @HiveField(4) final String reviewerEmail;

  Review({
    required this.rating,
    required this.comment,
    required this.date,
    required this.reviewerName,
    required this.reviewerEmail,
  });

  factory Review.fromJson(Map<String, dynamic> json) => Review(
    rating: json['rating'],
    comment: json['comment'],
    date: json['date'],
    reviewerName: json['reviewerName'],
    reviewerEmail: json['reviewerEmail'],
  );
}
