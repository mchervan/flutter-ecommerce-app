import 'package:flutter_ecommerce_app/src/model/category.dart';
import 'package:flutter_ecommerce_app/src/model/product.dart';

class AppData {
  static List<Product> productList = [
    Product(
      id: 1,
      name: 'Nike Air Max 200',
      price: 3699000, 
      isSelected: true,
      isliked: false,
      image: 'assets/shooe_tilt_1.png',
      category: "Trending Now",
    ),
    Product(
      id: 2,
      name: 'Nike Air Max 97',
      price: 3399000, 
      isliked: false,
      image: 'assets/shoe_tilt_2.png',
      category: "Trending Now",
      isSelected: false,
    ),
  ];

  static List<Product> cartList = [
    Product(
      id: 1,
      name: 'Nike Air Max 200',
      price: 3699000, 
      isSelected: true,
      isliked: false,
      image: 'assets/small_tilt_shoe_1.png',
      category: "Trending Now",
    ),
  ];

  static List<Category> categoryList = [
    Category(
      id: 1,
      name: "Sneakers",
      image: 'assets/shoe_thumb_2.png',
      isSelected: true,
    ),
    Category(
      id: 2,
      name: "Jacket", 
      image: 'assets/jacket.png',
      isSelected: false,
    ),
  ];

  static List<String> showThumbnailList = [
    "assets/shoe_thumb_1.png",
  ];

  static String description = "Nike Air Max shoe description...";
}