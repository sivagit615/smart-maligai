import '../models/product.dart';

class ProductService {
  static List<Product> products = [
    Product(
      name: "Rice",
      category: "Grocery",
      price: 50,
      quantity: 100,
    ),
    Product(
      name: "Sugar",
      category: "Grocery",
      price: 45,
      quantity: 80,
    ),
  ];
}