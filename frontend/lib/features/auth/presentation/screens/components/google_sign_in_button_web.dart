import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:google_sign_in_platform_interface/google_sign_in_platform_interface.dart';
import 'package:google_sign_in_web/google_sign_in_web.dart' as web;

Widget? googleIconButton() {
  return (GoogleSignInPlatform.instance as web.GoogleSignInPlugin)
      .renderButton(
    configuration: web.GSIButtonConfiguration(
      theme: web.GSIButtonTheme.filledBlue,
      size: web.GSIButtonSize.large,
      shape: web.GSIButtonShape.rectangular,
      type: web.GSIButtonType.icon,
    ),
  );
}
