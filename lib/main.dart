import 'package:chatx/common/services/navigation_service.dart';
import 'package:chatx/common/services/notification_service.dart';
import 'package:chatx/features/auth/presentation/riverpod/provider/auth_provider.dart';
import 'package:chatx/features/auth/presentation/screens/phone_number_screen.dart';
import 'package:chatx/features/screens/home_screen.dart';
import 'package:chatx/firebase_options.dart';
import 'package:chatx/routes/app_routes.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'common/services/local_notifications.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  final notificationService = NotificationService();
  await dotenv.load(fileName: ".env");
  await LocalNotifications.init();
  await notificationService.initFCM();
  FirebaseMessaging.onBackgroundMessage(_handleBackgroundMessage);
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(currentUserProvider);
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: NavigationService.navigationState,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      initialRoute: '/',
      onGenerateRoute: AppRoutes.generateRoute,
      home: userAsync.when(
        data: (user) {
          if (user == null) {
            return const PhoneNumberScreen();
          }
          return const HomeScreen();
        },
        loading: () =>
            const Scaffold(body: Center(child: CircularProgressIndicator())),
        error: (error, _) =>
            Scaffold(body: Center(child: Text('Error: $error'))),
      ),
    );
  }
}

Future<void> _handleBackgroundMessage(RemoteMessage message) async {
  await Firebase.initializeApp();

  if (message.notification != null) {
    debugPrint('Background Notification Title: ${message.notification!.title}');
    debugPrint('Background Notification Body: ${message.notification!.body}');
  } else {
    debugPrint('Background Data Message: ${message.data}');
  }
}
