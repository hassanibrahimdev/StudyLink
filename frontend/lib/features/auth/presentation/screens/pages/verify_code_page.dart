import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:study_link/features/auth/presentation/screens/mobile/mobile_verify_code_page.dart';
import 'package:study_link/features/auth/presentation/screens/web/web_verify_code_page.dart';

class VerifyCodePage extends StatelessWidget {
  const VerifyCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return (kIsWeb) ? const WebVerifyCodePage() : const MobileVerifyCodePage();
  }
}
