import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:rent_app/screens/book_mark_screen.dart';
import 'package:rent_app/screens/chat_screen.dart';
import 'package:rent_app/screens/messages_screens.dart';
import 'package:rent_app/screens/nearby_screen.dart';
import 'firebase_options.dart';
import 'package:rent_app/models/property.dart';
import 'package:rent_app/screens/home_screen.dart';
import 'package:rent_app/screens/login_screen.dart';
import 'package:rent_app/screens/profile_screen.dart';
import 'package:rent_app/screens/property_details_screen.dart';
import 'package:rent_app/screens/rent_screen.dart';
import 'package:rent_app/screens/signup_screen.dart';
import 'package:rent_app/screens/auth_wrapper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // ✅ لتعديل لون شريط الإشعارات
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Rent App',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 54, 156, 239),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const AuthWrapper(),
        HomeScreen.routeName: (context) => const HomeScreen(),
        LoginScreen.routeName: (context) => const LoginScreen(),
        SignUpScreen.routeName: (context) => const SignUpScreen(),
        RentScreen.routeName: (context) => const RentScreen(),
        PropertyDetailsScreen.routeName: (context) => PropertyDetailsScreen(
              property: ModalRoute.of(context)!.settings.arguments as Property,
            ),
        ProfileScreen.routeName: (context) => const ProfileScreen(),
        BookmarkScreen.routeName: (context) => const BookmarkScreen(),
        LocationScreen.routeName: (context) => const LocationScreen(),
        MessagesScreen.routeName: (context) => const MessagesScreen(),
        ChatScreen.routeName: (context) => const ChatScreen(ownerName: '', ownerImage: ''),
      },
    );
  }
}
