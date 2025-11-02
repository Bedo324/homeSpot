import 'package:flutter/material.dart';
import 'package:rent_app/models/property.dart';
import 'package:rent_app/widgets/description.dart';
import 'package:rent_app/widgets/image_and_address.dart';

class PropertyDetailsScreen extends StatelessWidget {
  final Property property;
  const PropertyDetailsScreen({super.key, required this.property});
  static const routeName = '/propertyDetailsScreen';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6FF),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: constraints.maxHeight,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ================= الصورة والعنوان =================
                      ImageAndAddress(property: property),

                      // ================= الوصف + باقي الصفحة =================
                      Description(property: property),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}


