import 'package:chatx/features/auth/domain/entity/user_entity.dart';
import 'package:chatx/features/auth/presentation/screens/otp_screen.dart';
import 'package:chatx/features/auth/presentation/screens/phone_number_screen.dart';
import 'package:chatx/features/auth/presentation/screens/setup_profile.dart';
import 'package:chatx/features/contacts/presentation/screens/contacts_screen.dart';
import 'package:chatx/features/screens/chat_screen.dart';
import 'package:chatx/features/screens/home_screen.dart';
import 'package:flutter/material.dart';

class AppRoutes {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (context) => HomeScreen());
      case '/phoneScreen':
        return MaterialPageRoute(builder: (context) => PhoneNumberScreen());
      case '/otpScreen':
        final args = settings.arguments as Map<String, dynamic>;
        return MaterialPageRoute(
          builder: (context) => OtpScreen(
            phoneNumber: args['phoneNumber'],
            verificationId: args['verificationId'],
          ),
        );
      case '/setupProfile':
        return MaterialPageRoute(builder: (context) => SetupProfile());
      case '/contacts':
        return MaterialPageRoute(builder: (context) => ContactsScreen());
      case '/chat':
        final user = settings.arguments as UserEntity;
        return MaterialPageRoute(builder: (context) => ChatScreen(user: user));
      default:
        return MaterialPageRoute(builder: (context) => SizedBox());
    }
  }
}
