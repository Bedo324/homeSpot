import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rent_app/widgets/custom_drawer.dart';
import 'package:rent_app/widgets/filter_chips.dart';
import 'package:rent_app/models/property.dart';
import 'package:rent_app/widgets/property_card.dart';
import 'package:rent_app/widgets/search_card.dart';
import 'package:rent_app/widgets/section_title.dart';
import 'package:rent_app/widgets/small_property_tile.dart';
import 'package:rent_app/widgets/top_bar.dart';
import 'package:rent_app/widgets/shimmer_property_card.dart';
import 'package:rent_app/widgets/shimmer_small_tile.dart';

class RentScreen extends StatefulWidget {
  const RentScreen({super.key});
  static const routeName = '/rentScreen';

  @override
  State<RentScreen> createState() => _RentScreenState();
}

class _RentScreenState extends State<RentScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool isLoading = true;

  String selectedFilter = "All";
  String searchQuery = "";

  List<Property> allProperties = [];
  List<Property> filteredProperties = [];

  @override
  void initState() {
    super.initState();
    _loadProperties();
  }

  Future<void> _loadProperties() async {
    try {
      await Future.delayed(const Duration(seconds: 2)); // simulate API loading
      allProperties = demoProperties;
      filteredProperties = allProperties;
      setState(() {
        isLoading = false;
      });
    } catch (e) {
      debugPrint("❌ Error loading properties: $e");
    }
  }

  // ✅ فلترة العقارات حسب النوع
  void _applyFilter(String type) {
    setState(() {
      selectedFilter = type;
      _filterAndSearch();
    });
  }

  // ✅ البحث في العنوان أو العنوان الفرعي
  void _onSearchChanged(String query) {
    setState(() {
      searchQuery = query;
      _filterAndSearch();
    });
  }

  // ✅ دمج الفلترة والبحث مع بعض
  void _filterAndSearch() {
    List<Property> temp = allProperties;

    if (selectedFilter != "All") {
      temp = temp
          .where((p) => p.id.toLowerCase() == selectedFilter.toLowerCase())
          .toList();
    }

    if (searchQuery.isNotEmpty) {
      temp = temp
          .where((p) =>
              p.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
              p.address.toLowerCase().contains(searchQuery.toLowerCase()))
          .toList();
    }

    filteredProperties = temp;
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        SystemNavigator.pop();
        return false;
      },
      child: Scaffold(
        key: _scaffoldKey,
        drawer: const CustomDrawer(),
        drawerEdgeDragWidth: 90,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TopBar(onMenuTap: () {
                  _scaffoldKey.currentState?.openDrawer();
                }),
                const SizedBox(height: 16),

                // 🟦 البحث
                SearchCard(onSearchChanged: _onSearchChanged),
                const SizedBox(height: 16),

                // 🟧 الفلاتر
                FilterChips(onFilterSelected: _applyFilter),
                const SizedBox(height: 18),

                // 🟨 المحتوى
                Expanded(
                  child: isLoading
                      ? _buildShimmer()
                      : filteredProperties.isEmpty
                          ? const Center(
                              child: Text(
                                "No properties found 🔍",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                              ),
                            )
                          : _buildPropertyList(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // 🔸 شيمر أثناء التحميل
  Widget _buildShimmer() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(title: 'Near from you'),
          const SizedBox(height: 12),
          SizedBox(
            height: 230,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 4,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) => const ShimmerPropertyCard(),
            ),
          ),
          const SizedBox(height: 18),
          const SectionTitle(title: 'Best for you'),
          const SizedBox(height: 12),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: 6,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) => const ShimmerSmallTile(),
          ),
        ],
      ),
    );
  }

  // 🔹 قائمة العقارات بعد التحميل
  Widget _buildPropertyList() {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle(title: 'Near from you'),
          const SizedBox(height: 12),
          SizedBox(
            height: 230,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: filteredProperties.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final p = filteredProperties[index];
                return PropertyCard(property: p);
              },
            ),
          ),
          const SizedBox(height: 18),
          const SectionTitle(title: 'Best for you'),
          const SizedBox(height: 12),
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: filteredProperties.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final p = filteredProperties[index];
              return SmallPropertyTile(property: p);
            },
          ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }
}
