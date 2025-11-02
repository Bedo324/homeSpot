import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rent_app/models/database.dart';
import 'package:rent_app/models/property.dart';
import 'package:rent_app/widgets/custom_drawer.dart';
import 'package:rent_app/widgets/section_title.dart';
import 'package:rent_app/widgets/small_property_tile.dart';
import 'package:rent_app/widgets/top_bar.dart';

class BookmarkScreen extends StatefulWidget {
  const BookmarkScreen({super.key});
  static const routeName = '/bookmarkScreen';

  @override
  State<BookmarkScreen> createState() => _BookmarkScreenState();
}

class _BookmarkScreenState extends State<BookmarkScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  List<Property> favoriteProperties = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    final favorites = await DatabaseHelper.instance.getBookmarks();
    setState(() {
      favoriteProperties = favorites;
    });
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
        drawerEdgeDragWidth: 60,
        backgroundColor: const Color(0xFFF6F6FF),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TopBar(onMenuTap: () {
                  _scaffoldKey.currentState?.openDrawer();
                }),
                const SizedBox(height: 20),
                const SectionTitle(title: 'Your Bookmarks'),
                const SizedBox(height: 12),
                Expanded(
                  child: favoriteProperties.isEmpty
                      ? const Center(
                          child: Text(
                            'No bookmarked properties yet.',
                            style: TextStyle(color: Colors.grey, fontSize: 16),
                          ),
                        )
                      : ListView.separated(
                          itemCount: favoriteProperties.length,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            final property = favoriteProperties[index];
                            return SmallPropertyTile(
                              property: property,
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
