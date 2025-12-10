import 'package:flutter/material.dart';

class DriverBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const DriverBottomNavBar({
    Key? key,
    required this.currentIndex,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Color(0xFFE5E7EB),
            offset: Offset(0, -1),
            blurRadius: 0,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _buildNavItem(Icons.home, 'Home', currentIndex == 0, onTap: () => onTap(0)),
          _buildNavItem(Icons.directions_bus, 'Trip', currentIndex == 1, onTap: () => onTap(1)),
          _buildNavItem(Icons.confirmation_number, 'Tickets', currentIndex == 2, onTap: () => onTap(2)),
          _buildNavItem(Icons.person, 'Profile', currentIndex == 3, onTap: () => onTap(3)),
        ],
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, bool isActive, {required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isActive ? Color(0xFF2563EB) : Color(0xFF9CA3AF),
            size: 24,
          ),
          SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: isActive ? Color(0xFF2563EB) : Color(0xFF9CA3AF),
            ),
          ),
        ],
      ),
    );
  }
}