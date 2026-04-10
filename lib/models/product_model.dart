import 'package:untitled5/constants.dart';

class ProductModel {
  final int id;
  final String title;
  final String description;
  final String category;
  final double price;
  final double discount;
  final int stock;
  final List<String> images;

  ProductModel({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.price,
    required this.discount,
    required this.stock,
    required this.images,
  });

factory ProductModel.fromJson(jsonData) {
  return ProductModel(
    id: jsonData[KId],
    title: jsonData[KTitle],
    description: jsonData[KDescription],
    category: jsonData[KCategory],
    price: jsonData[KPrice].toDouble(),
    discount: jsonData[KDiscountPercentage].toDouble(),
    stock: jsonData[KStock],
    images: List<String>.from(jsonData[KImages]), 
  );
}
}




