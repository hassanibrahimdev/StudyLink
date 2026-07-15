import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_link/features/auth/presentation/cubit/login_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/sign_up_cubit.dart';
import 'package:study_link/features/auth/presentation/screens/pages/forget_password_page.dart';
import 'package:study_link/features/auth/presentation/screens/pages/login_page.dart';
import 'package:study_link/features/auth/presentation/screens/pages/sign_up_page.dart';
import 'package:study_link/router/router_names.dart';

import '../core/injection_container.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RouterNames.signup,
  routes: [
    GoRoute(
      path: RouterNames.signup,
      builder: (context, state) => BlocProvider(
        create: (BuildContext context) => sl<SignUpCubit>(),
        child: const SignUpPage(),
      ),
    ),
    GoRoute(
      path: RouterNames.login,
      builder: (context, state) => BlocProvider(
        create: (context) => sl<LoginCubit>(),
        child: const LoginPage(),
      ),
    ),
    GoRoute(
      path: RouterNames.forgetPassword,
      builder: (context, state) => const ForgetPasswordPage(),
    ),
  ],
);
