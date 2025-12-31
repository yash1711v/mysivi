import 'package:flutter/material.dart';

class CustomAppBarSwitcher extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int>? onChanged;

  const CustomAppBarSwitcher({
    super.key,
    required this.selectedIndex,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildTab(0, 'Users', context),
          _buildTab(1, 'Chat History', context),
        ],
      ),
    );
  }

  Widget _buildTab(int index, String label, BuildContext context) {
    final isSelected = selectedIndex == index;
    return GestureDetector(
      onTap: () => onChanged?.call(index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blue : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.grey[700],
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

