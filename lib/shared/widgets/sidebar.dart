import 'package:flutter/material.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({
    super.key,
    required this.onSelect,
    required this.selectedPage,
  });

  final Function(String page) onSelect;
  final String selectedPage;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: double.infinity,
      color: Colors.grey[900],
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          children: [
            const SizedBox(height: 30),

            const CircleAvatar(
              radius: 35,
              child: Icon(Icons.person),
            ),

            const SizedBox(height: 10),

            const Text(
              "Admin",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 30),

            const Divider(color: Colors.white24),

            _buildItem(
              icon: Icons.home,
              label: "Home",
              page: "home",
            ),

            _buildItem(
              icon: Icons.dashboard,
              label: "Dashboard",
              page: "dashboard",
            ),

            _buildItem(
              icon: Icons.shopping_bag,
              label: "Products",
              page: "products",
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItem({
    required IconData icon,
    required String label,
    required String page,
  }) {
    final bool isSelected = selectedPage == page;

    return ListTile(
      hoverColor: Colors.grey,
      selected: isSelected,
      selectedTileColor: Colors.grey,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16),
      leading: Icon(icon, color: Colors.white),
      title: Text(
        label,
        style: const TextStyle(color: Colors.white),
      ),
      onTap: () => onSelect(page),
    );
  }
}