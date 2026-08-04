import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_link/features/auth/presentation/cubit/login_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/login_state.dart';
import 'package:study_link/features/auth/presentation/screens/mobile/mobile_login_page.dart';
import 'package:study_link/features/auth/presentation/screens/pages/verify_code_page.dart';
import 'package:study_link/features/auth/presentation/screens/web/web_login_page.dart';
import 'package:study_link/router/router_names.dart';

import '../../../../../core/injection_container.dart';
import '../../cubit/verify_code_cubit.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<LoginCubit, LoginState>(
      listener: (BuildContext context, LoginState state) {
        if (state is LoginEmailNotVerified) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => BlocProvider(
                create: (context) => sl<VerifyCodeCubit>(),
                child: VerifyCodePage(),
              ),
            ),
          );
        }
        if (state is LoginSuccess) {
          context.go(RouterNames.viewClass);
        }
      },
      child: (kIsWeb) ? const WebLoginPage() : const MobileLoginPage(),
    );
  }
}
