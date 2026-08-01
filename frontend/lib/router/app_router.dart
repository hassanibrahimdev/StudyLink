import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_link/features/auth/presentation/cubit/github_call_back_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/google_call_back_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/login_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/sign_up_cubit.dart';
import 'package:study_link/features/auth/presentation/screens/pages/forget_password_page.dart';
import 'package:study_link/features/auth/presentation/screens/pages/github_call_back_page.dart';
import 'package:study_link/features/auth/presentation/screens/pages/google_call_back_page.dart';
import 'package:study_link/features/auth/presentation/screens/pages/login_page.dart';
import 'package:study_link/features/auth/presentation/screens/pages/sign_up_page.dart';
import 'package:study_link/router/router_names.dart';

import '../core/injection_container.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: RouterNames.signup,
  routes: [
    GoRoute(
      path: RouterNames.signup,

      builder: (context, state) {
        final error = state.extra as String?;
        return BlocProvider(
          create: (BuildContext context) => sl<SignUpCubit>(),
          child: SignUpPage(error: error),
        );
      },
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
    GoRoute(
      path: RouterNames.googleCallback,
      builder: (context, state) => BlocProvider(
        create: (context) => sl<GoogleCallBackCubit>(),
        child: const GoogleCallBackPage(),
      ),
    ),
    GoRoute(
      path: RouterNames.githubCallback,
      builder: (context, state) => BlocProvider(
        create: (context) => sl<GithubCallBackCubit>(),
        child: GithubCallBackPage(
          uri: state.uri,
        ),
      ),
    ),
  ],
);
