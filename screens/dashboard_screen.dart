import 'package:flutter/material.dart';
import 'products_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  Widget dashboardCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Widget? screen,
  ) {
    return GestureDetector(
      onTap: () {
        if (screen != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => screen,
            ),
          );
        }
      },
      child: Card(
        elevation: 5,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 40,
              color: Colors.green,
            ),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(title),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          children: [
            dashboardCard(
              context,
              "Products",
              "150",
              Icons.inventory,
              const ProductsScreen(),
            ),
            dashboardCard(
              context,
              "Low Stock",
              "12",
              Icons.warning,
              null,
            ),
            dashboardCard(
              context,
              "Sales",
              "₹5000",
              Icons.currency_rupee,
              null,
            ),
            dashboardCard(
              context,
              "Alerts",
              "5",
              Icons.notifications,
              null,
            ),
          ],
        ),
      ),
    );
  }
}