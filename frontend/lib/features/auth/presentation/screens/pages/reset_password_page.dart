import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:study_link/features/auth/presentation/screens/mobile/mobile_reset_password_page.dart';
import 'package:study_link/features/auth/presentation/screens/web/web_reset_password_page.dart';

class ResetPasswordPage extends StatelessWidget {
  const ResetPasswordPage({super.key, required this.email});

  final String email;

  @override
  Widget build(BuildContext context) {
    return (kIsWeb)
        ? WebResetPasswordPage(email: email)
        : MobileResetPasswordPage(email: email);
  }
}
