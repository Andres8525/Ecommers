import 'package:flutter/material.dart';
import '../models/product.dart';
import 'details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<Product> products = [
    Product(
      "Laptop",
      1500,
      "High performance laptop",
      "assets/images/laptop.jpg",
    ),
    Product(
      "Smartphone",
      900,
      "Latest generation smartphone",
      "assets/images/phone.jpg",
    ),
    Product(
      "Tablet",
      600,
      "Portable tablet device",
      "assets/images/tablet.jpg",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("E-Commerce Store")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView.builder(
          itemCount: products.length,
          itemBuilder: (context, index) {
            var product = products[index];

            return Card(
              elevation: 6,
              margin: const EdgeInsets.only(bottom: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(15),
                leading: CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.indigo.shade100,
                  child: const Icon(Icons.shopping_bag, color: Colors.indigo),
                ),
                title: Text(
                  product.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                subtitle: Text(
                  "\$${product.price}",
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
                trailing: const Icon(Icons.arrow_forward_ios, size: 18),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DetailsScreen(product: product),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
