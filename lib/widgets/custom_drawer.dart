import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:rent_app/screens/book_mark_screen.dart';
import 'package:rent_app/screens/home_screen.dart';
import 'package:rent_app/screens/messages_screens.dart';
import 'package:rent_app/screens/nearby_screen.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(24),
          bottomRight: Radius.circular(24),
        ),
      ),
      backgroundColor: Colors.blueAccent,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 24.0, horizontal: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const CircleAvatar(
                radius: 36,
                backgroundImage: NetworkImage(
                    'https://marketplace.canva.com/gJly0/MAGDkMgJly0/1/tl/canva-user-profile-icon-vector.-avatar-or-person-icon.-profile-picture%2C-portrait-symbol.-MAGDkMgJly0.png'),
              ),
              const SizedBox(height: 12),
              const Text(
                'Abdelrahman Yasser',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Text(
                'user@email.com',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
              const SizedBox(height: 24),
              const Divider(color: Colors.white30),
              const SizedBox(height: 16),

              // القوائم المتفاعلة
              _drawerItem(
                context,
                icon: Icons.home,
                title: 'Home',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/rentScreen');
                },
              ),
              _drawerItem(
                context,
                icon: Icons.person,
                title: 'Profile',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/profileScreen');
                },
              ),
              _drawerItem(
                context,
                icon: Icons.location_on,
                title: 'Nearby',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, LocationScreen.routeName);
                },
              ),
              _drawerItem(
                context,
                icon: Icons.bookmark,
                title: 'Bookmark',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, BookmarkScreen.routeName);
                },
              ),
              _drawerItem(
                context,
                icon: Icons.notifications,
                title: 'Notification',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/notificationScreen');
                },
              ),
              _drawerItem(
                context,
                icon: Icons.message,
                title: 'Message',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, MessagesScreen.routeName);
                },
              ),
              const SizedBox(height: 10),
              const Divider(color: Colors.white30),
              _drawerItem(
                context,
                icon: Icons.settings,
                title: 'Setting',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/settingsScreen');
                },
              ),
              _drawerItem(
                context,
                icon: Icons.help_outline,
                title: 'Help',
                onTap: () {
                  Navigator.pop(context);
                  Navigator.pushNamed(context, '/helpScreen');
                },
              ),
              _drawerItem(
  context,
  icon: Icons.logout,
  title: 'Logout',
  onTap: () async {
    // 🔹 تسجيل الخروج من Firebase
    await FirebaseAuth.instance.signOut();

    // 🔹 الانتقال إلى صفحة تسجيل الدخول واستبدال الشاشة الحالية
    Navigator.pushReplacementNamed(context, HomeScreen.routeName);

    // 🔹 رسالة تأكيد
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Logged out successfully!')),
    );
  },
),

              const Spacer(),
              Center(
                child: Text(
                  'v1.0.0',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.6),
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // عنصر Drawer متفاعل
  static Widget _drawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.white),
      title: Text(title, style: const TextStyle(color: Colors.white, fontSize: 15)),
      onTap: onTap,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      hoverColor: Colors.white10,
      splashColor: Colors.white24,
    );
  }
}
