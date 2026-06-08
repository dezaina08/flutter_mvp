import 'package:flutter/material.dart';
import '../../shared/widgets/buttons/primary_button.dart';
import '../../shared/widgets/dropdowns/app_dropdown.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  String category = "All Categories";
  String stock = "All Stock";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      "Products",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Text(
                      "Monday, June 8, 2026",
                      style: TextStyle(color: Colors.grey),
                    ),
                  ],
                ),

                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.dark_mode_outlined),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Search + filters row
            Row(
              children: [
                // Search box
                Expanded(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Search name or SKU...",
                      prefixIcon: const Icon(Icons.search),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                // Category dropdown
                AppDropdown<String>(
                  value: category,
                  items: const [
                    "All Categories",
                    "Electronics",
                    "Clothing",
                    "Food",
                  ],
                  hint: "Category",
                  onChanged: (value) {
                    setState(() {
                      category = value!;
                    });
                  },
                ),

                const SizedBox(width: 10),

                // Stock dropdown
                AppDropdown<String>(
                  value: stock,
                  items: const [
                    "All Stock",
                    "In Stock",
                    "Low Stock",
                    "Out of Stock",
                  ],
                  hint: "Stock",
                  onChanged: (value) {
                    setState(() {
                      stock = value!;
                    });
                  },
                ),

                const SizedBox(width: 10),

                // Add Product Button
                PrimaryButton(
                  text: "Add Product",
                  icon: Icons.add,
                  onPressed: () {},
                ),
              ],
            ),

            const SizedBox(height: 30),

            // Empty state card
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Center(
                  child: EmptyState(),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Empty state widget
class EmptyState extends StatelessWidget {
  const EmptyState({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: const [
        Icon(
          Icons.inventory_2_outlined,
          size: 60,
          color: Colors.grey,
        ),
        SizedBox(height: 10),
        Text(
          "No products found",
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: 6),
        Text(
          "Add your first product to get started.",
          style: TextStyle(color: Colors.grey),
        ),
      ],
    );
  }
}