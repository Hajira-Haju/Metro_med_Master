import 'package:flutter/material.dart';
import 'package:metro_med_grp/presentation/drawer_screen/controller/drawer_controller.dart';

class DrawerWidget {
    Widget drawerItem({
    required IconData icon,
    required String title,
    required int index,
    required DrawerControllers controller,
    required VoidCallback onTap,
    Color? color,
  }) {
    final isSelected = controller.selectedDrawerIndex.value == index;
    return Container(
      color: isSelected
          ? const Color(0xFF1a3a5f).withOpacity(0.5)
          : Colors.transparent,
      child: ListTile(
        leading: Icon(icon, color: color ?? Colors.white70),
        title: Text(title,
            style: TextStyle(
                color: color ?? (isSelected ? Colors.white : Colors.white70),
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
        onTap: onTap,
      ),
    );
  }
}