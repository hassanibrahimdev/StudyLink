import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:study_link/features/auth/presentation/screens/mobile/mobile_forget_password_page.dart';
import 'package:study_link/features/auth/presentation/screens/web/web_forget_password_page.dart';

class ForgetPasswordPage extends StatelessWidget {
  const ForgetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return (kIsWeb)
        ? const WebForgetPasswordPage()
        : const MobileForgetPasswordPage();
  }
}
