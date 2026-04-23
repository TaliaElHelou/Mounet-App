import 'package:flutter/material.dart';

class ShopBottomNavBar extends StatelessWidget {
  final int selectedIndex;

  const ShopBottomNavBar({
    Key? key,
    this.selectedIndex = 0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(context, Icons.monetization_on_outlined, 0, '/all-listings'),
              _buildNavItem(context, Icons.add_box_outlined, 1, '/add-listing'),
              _buildNavItem(context, Icons.shopping_cart_outlined, 2, '/received-orders'),
              _buildNavItem(context, Icons.payment_outlined, 3, '/placed-orders'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, IconData icon, int index, String route) {
    final isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(context, route);
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF5A9B5E).withOpacity(0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          size: 26,
          color: isSelected ? const Color(0xFF5A9B5E) : Colors.black54,
        ),
      ),
    );
  }
}
