import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:firebase_core/firebase_core.dart';

import 'app.dart';

Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Firebase'i başlat (mock olarak - gerçek projede firebase_options.dart gerekli)
  try {
    await Firebase.initializeApp(
      options: const FirebaseOptions(
        apiKey: "mock-api-key",
        appId: "1:123456789:web:abcdef",
        messagingSenderId: "123456789",
        projectId: "heplink-mock",
      ),
    );
  } catch (e) {
    print('Firebase başlatma hatası (mock): $e');
  }
  
  runApp(const ProviderScope(child: HeplinkApp()));
}
