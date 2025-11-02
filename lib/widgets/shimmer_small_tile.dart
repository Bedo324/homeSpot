import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerSmallTile extends StatelessWidget {
  const ShimmerSmallTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Row(
        children: [
          Container(
            height: 80,
            width: 100,
            decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(height: 14, width: 160, color: Colors.grey),
                const SizedBox(height: 6),
                Container(height: 12, width: 100, color: Colors.grey),
                const SizedBox(height: 6),
                Container(height: 12, width: 60, color: Colors.grey),
              ],
            ),
          )
        ],
      ),
    );
  }
}
