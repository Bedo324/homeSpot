import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:rent_app/models/property.dart';
import 'package:rent_app/screens/property_details_screen.dart';
import 'package:rent_app/models/database.dart';

class SmallPropertyTile extends StatefulWidget {
  final Property property;
  const SmallPropertyTile({super.key, required this.property});

  @override
  State<SmallPropertyTile> createState() => _SmallPropertyTileState();
}

class _SmallPropertyTileState extends State<SmallPropertyTile> {
  bool isBookmarked = false;

  @override
  void initState() {
    super.initState();
    _checkBookmarkStatus();
  }

  Future<void> _checkBookmarkStatus() async {
    final exists =
        await DatabaseHelper.instance.isBookmarked(widget.property.title);
    if (mounted) {
      setState(() {
        isBookmarked = exists;
      });
    }
  }

  Future<void> _toggleBookmark() async {
    if (isBookmarked) {
      await DatabaseHelper.instance.removeBookmark(widget.property.title);
      _showMessage("Removed from bookmarks");
    } else {
      await DatabaseHelper.instance.addBookmark(widget.property);
      _showMessage("Added to bookmarks");
    }

    if (mounted) {
      setState(() {
        isBookmarked = !isBookmarked;
      });
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.black87,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                PropertyDetailsScreen(property: widget.property),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: const [
            BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4)),
          ],
        ),
        margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 📸 الصورة باستخدام CachedNetworkImage
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: widget.property.imageUrl,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  width: 80,
                  height: 80,
                  color: Colors.grey[300],
                ),
                errorWidget: (context, url, error) =>
                    const Icon(Icons.broken_image, color: Colors.grey, size: 40),
              ),
            ),
            const SizedBox(width: 12),

            // 🏠 تفاصيل العقار
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.property.title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    widget.property.price,
                    style: const TextStyle(
                      color: Colors.blueAccent,
                      fontWeight: FontWeight.w600,
                      fontSize: 13,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.bed, size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(
                        '${widget.property.bedrooms} Bed',
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      const SizedBox(width: 10),
                      const Icon(Icons.bathtub, size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(
                        '${widget.property.bathrooms} Bath',
                        style: const TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // 🔖 زر الإضافة للمفضلة
            IconButton(
              icon: Icon(
                isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                color: isBookmarked ? Colors.blueAccent : Colors.grey[700],
              ),
              onPressed: _toggleBookmark,
            ),
          ],
        ),
      ),
    );
  }
}
