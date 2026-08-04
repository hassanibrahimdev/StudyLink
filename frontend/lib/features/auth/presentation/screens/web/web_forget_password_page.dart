import 'package:flutter/material.dart';

import '../components/forget_password_components.dart';

class WebForgetPasswordPage extends StatelessWidget {
  const WebForgetPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: forgetPasswordAppBar(context),
      body: Center(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 25.0, vertical: 30.0),
          width: 700,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.surface,
            borderRadius: BorderRadius.circular(15),
          ),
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
      ),
    );
  }
}
