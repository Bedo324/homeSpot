import 'package:flutter/material.dart';
class TopBar extends StatelessWidget {
  final VoidCallback onMenuTap;
  const TopBar({required this.onMenuTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: const Icon(Icons.menu, size: 26),
          onPressed: onMenuTap,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Location', style: TextStyle(color: Colors.grey[500], fontSize: 12)),
            const SizedBox(height: 4),
            Row(
              children: [
                const Text('Zagazig', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
                Icon(Icons.keyboard_arrow_down, size: 20, color: Colors.grey[700])
              ],
            )
          ],
        ),
      ],
    );
  }
}
