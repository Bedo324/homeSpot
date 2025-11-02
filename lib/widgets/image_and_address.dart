import 'package:flutter/material.dart';
import 'package:rent_app/models/property.dart';
import 'package:rent_app/models/database.dart';

class ImageAndAddress extends StatefulWidget {
  const ImageAndAddress({
    super.key,
    required this.property,
  });

  final Property property;

  @override
  State<ImageAndAddress> createState() => _ImageAndAddressState();
}

class _ImageAndAddressState extends State<ImageAndAddress> {
  bool isBookmarked = false;

  @override
  void initState() {
    super.initState();
    _checkBookmarkStatus();
  }

  Future<void> _checkBookmarkStatus() async {
    final exists = await DatabaseHelper.instance.isBookmarked(widget.property.title);
    setState(() {
      isBookmarked = exists;
    });
  }

  Future<void> _toggleBookmark() async {
    if (isBookmarked) {
      await DatabaseHelper.instance.removeBookmark(widget.property.title);
      _showMessage("Removed from bookmarks");
    } else {
      await DatabaseHelper.instance.addBookmark(widget.property);
      _showMessage("Added to bookmarks");
    }

    setState(() {
      isBookmarked = !isBookmarked;
    });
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
    return Stack(
      children: [
        // 🖼 صورة العقار
        ClipRRect(
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(24),
            bottomRight: Radius.circular(24),
          ),
          child: Image.network(
            widget.property.imageUrl,
            width: double.infinity,
            height: 250,
            fit: BoxFit.cover,
          ),
        ),

        // 🔙 زر الرجوع
        Positioned(
          top: 16,
          left: 16,
          child: CircleAvatar(
            radius: 20,
            backgroundColor: Colors.black.withOpacity(0.2),
            child: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),

        // 🔖 زر الحفظ (Bookmark)
        Positioned(
          top: 16,
          right: 16,
          child: CircleAvatar(
            radius: 20,
            backgroundColor: Colors.black.withOpacity(0.2),
            child: IconButton(
              icon: Icon(
                isBookmarked ? Icons.bookmark : Icons.bookmark_border,
                color: Colors.white,
              ),
              onPressed: _toggleBookmark,
            ),
          ),
        ),

        // 🏠 النصوص أسفل الصورة
        Positioned(
          bottom: 20,
          left: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.property.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                widget.property.address,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.bed, color: Colors.white, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    "${widget.property.bedrooms} Bedroom",
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                  const SizedBox(width: 12),
                  const Icon(Icons.bathtub, color: Colors.white, size: 16),
                  const SizedBox(width: 4),
                  Text(
                    "${widget.property.bathrooms} Bathroom",
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
