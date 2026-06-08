import 'package:flutter/material.dart';
import '../../shared/widgets/sidebar.dart';
import '../../products/screens/product_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String page = "home";

  void setPage(String value) {
    setState(() {
      page = value;
    });
  }

  Widget _buildPage() {
    switch (page) {
      case "home":
        return const Center(
          child: Text(
            "Home Page",
            style: TextStyle(fontSize: 24),
          ),
        );

      case "dashboard":
        return const Center(
          child: Text(
            "Dashboard Page",
            style: TextStyle(fontSize: 24),
          ),
        );

      case "products":
        return const ProductScreen();

      default:
        return const Center(
          child: Text("Page not found"),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          Sidebar(
            selectedPage: page,
            onSelect: setPage,
          ),

          Expanded(
            child: Container(
              color: Colors.grey[100],
              child: _buildPage(),
            ),
          ),
        ],
      ),
    );
  }
}