import 'package:flutter/material.dart';
import 'package:study_link/features/auth/presentation/screens/components/forget_password_components.dart';

class MobileForgetPasswordPage extends StatelessWidget {
  const MobileForgetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: forgetPasswordAppBar(context),
      body: Padding(
        padding: EdgeInsetsGeometry.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              forgetPasswordTitle(context),
              const SizedBox(height: 20.0),
              const ForgetPasswordForm(),
            ],
          ),
        ),
      ),
    );
  }
}
