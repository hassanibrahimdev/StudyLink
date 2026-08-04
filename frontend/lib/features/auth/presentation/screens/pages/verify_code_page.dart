import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_link/features/auth/presentation/cubit/verify_code_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/verify_code_state.dart';
import 'package:study_link/features/auth/presentation/screens/mobile/mobile_verify_code_page.dart';
import 'package:study_link/features/auth/presentation/screens/web/web_verify_code_page.dart';
import 'package:study_link/router/router_names.dart';

class VerifyCodePage extends StatelessWidget {
  const VerifyCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<VerifyCodeCubit, VerifyCodeState>(
      listener: (BuildContext context, VerifyCodeState state) {
        if (state.isSuccess) {
          context.go(RouterNames.viewClass);
        }
      },
      child: (kIsWeb)
          ? const WebVerifyCodePage()
          : const MobileVerifyCodePage(),
    );
  }
}
