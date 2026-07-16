import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:google_sign_in_platform_interface/google_sign_in_platform_interface.dart';
import 'package:google_sign_in_web/google_sign_in_web.dart' as web;

class RegistrationServices extends StatelessWidget {
  const RegistrationServices({super.key, required this.googleSignIn});

  final Future<void> Function() googleSignIn;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 30.0),
        const Row(
          children: [
            Expanded(child: Divider()),
            Text("Or Continue With"),
            Expanded(child: Divider()),
          ],
        ),
        const SizedBox(height: 40.0),
        (kIsWeb)
            ? (GoogleSignInPlatform.instance as web.GoogleSignInPlugin)
                  .renderButton(
                    configuration: web.GSIButtonConfiguration(
                      theme: web.GSIButtonTheme.filledBlue,
                      size: web.GSIButtonSize.large,
                      shape: web.GSIButtonShape.rectangular,
                      type: .icon,
                    ),
                  )
            : SizedBox(
                width: double.infinity,
                height: 50,
                child: OutlinedButton.icon(
                  onPressed: googleSignIn,
                  icon: Image.asset("assets/images/google-icon.png", width: 20),
                  label: const Text("Google"),
                ),
              ),

        const SizedBox(height: 12),

        // Facebook button
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.facebook),
            label: const Text("Facebook"),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1877F2),
              foregroundColor: Colors.white,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.school, color: Theme.of(context).primaryColor, size: 30.0),
        SizedBox(width: 10.0),
        Text("StudyLink", style: Theme.of(context).textTheme.titleLarge!),
      ],
    );
  }
}
