import 'package:flutter/material.dart';
import 'package:study_link/core/layout/web_tab_bar.dart';

import 'mobile_navigation.dart';

class AppShell extends StatelessWidget {
  final Widget child;

  const AppShell({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

    return Scaffold(
      body: child,

      bottomNavigationBar: isMobile
          ? const MobileNavigation()
          : null,
    );
  }
}