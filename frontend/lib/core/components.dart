import 'package:flutter/material.dart';

class RegistrationServices extends StatefulWidget {
  const RegistrationServices({
    super.key,
    required this.googleSignIn,
    required this.githubSignIn,
  });

  final Future<void> Function() googleSignIn;
  final Future<void> Function() githubSignIn;

  @override
  State<RegistrationServices> createState() => _RegistrationServicesState();
}

class _RegistrationServicesState extends State<RegistrationServices> {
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
        SizedBox(
          width: double.infinity,
          height: 50,
          child: OutlinedButton.icon(
            onPressed: widget.googleSignIn,
            icon: Image.asset("assets/images/google-icon.png", width: 20),
            label: const Text("Google"),
          ),
        ),

        const SizedBox(height: 12),

        // Github button
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton.icon(
            onPressed: widget.githubSignIn,
            icon: Image.asset("assets/images/github-icon.png", width: 20),
            label: const Text("Github"),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0969DA),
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
