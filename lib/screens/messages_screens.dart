import 'package:flutter/material.dart';
import 'package:rent_app/models/property.dart';
import 'package:rent_app/screens/chat_screen.dart';
import 'package:rent_app/widgets/custom_drawer.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});
  static const String routeName = '/messages';

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    // get unique owners (avoid showing same owner multiple times)
    final owners = {
      for (var p in demoProperties) p.ownerName: p.ownerImage,
    }.entries.toList();

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: const Color(0xFFF6F6FF),

      // ✅ Drawer
      drawer: const CustomDrawer(),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Messages",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black87),
          onPressed: () {
            _scaffoldKey.currentState?.openDrawer();
          },
        ),
      ),

      // ✅ Messages list
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: owners.length,
        itemBuilder: (context, index) {
          final ownerName = owners[index].key;
          final ownerImage = owners[index].value;

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              leading: CircleAvatar(
                radius: 28,
                backgroundImage: NetworkImage(ownerImage),
              ),
              title: Text(
                ownerName,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: const Text(
                "Tap to chat",
                style: TextStyle(color: Colors.grey),
              ),
              trailing: const Icon(
                Icons.chat_bubble_outline,
                color: Colors.blueAccent,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              tileColor: Colors.white,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ChatScreen(
                      ownerName: ownerName,
                      ownerImage: ownerImage,
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
