import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_custom_photos_app/ui/app_scaffold.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  try {
    await Firebase.initializeApp();
  } catch (e) {
    debugPrint('Firebase not configured. Running with mock data. Error: $e');
  }

  runApp(
    const ProviderScope(
      child: CustomPhotosApp(),
    ),
  );
}

class CustomPhotosApp extends StatelessWidget {
  const CustomPhotosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const CupertinoApp(
      title: 'Custom Photos',
      theme: CupertinoThemeData(
        brightness: Brightness.light,
        primaryColor: CupertinoColors.systemBlue,
      ),
      home: AppScaffold(),
      debugShowCheckedModeBanner: false,
    );
  }
}
