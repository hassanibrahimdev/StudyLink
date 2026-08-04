import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_link/core/layout/app_shell.dart';
import 'package:study_link/features/auth/presentation/cubit/github_call_back_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/google_call_back_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/login_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/sign_up_cubit.dart';
import 'package:study_link/features/auth/presentation/screens/pages/forget_password_page.dart';
import 'package:study_link/features/auth/presentation/screens/pages/github_call_back_page.dart';
import 'package:study_link/features/auth/presentation/screens/pages/google_call_back_page.dart';
import 'package:study_link/features/auth/presentation/screens/pages/login_page.dart';
import 'package:study_link/features/auth/presentation/screens/pages/sign_up_page.dart';
import 'package:study_link/features/class/presentation/cubit/class_details_cubit.dart';
import 'package:study_link/features/class/presentation/cubit/create_class_cubit.dart';
import 'package:study_link/features/class/presentation/cubit/my_classes_cubit.dart';
import 'package:study_link/features/class/presentation/screens/pages/class_details_page.dart';
import 'package:study_link/features/class/presentation/screens/pages/create_class_page.dart';
import 'package:study_link/features/class/presentation/screens/pages/my_classes_page.dart';
import 'package:study_link/router/router_names.dart';

import '../core/injection_container.dart';
import '../features/class/domain/entities/my_class.dart';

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
        child: GithubCallBackPage(uri: state.uri),
      ),
    ),
    ShellRoute(
      builder: (context, state, child) {
        return AppShell(child: child);
      },
      routes: [
        GoRoute(
          path: RouterNames.viewClass,
          builder: (context, state) => BlocProvider(
            create: (BuildContext context) => sl<MyClassesCubit>(),
            child: const MyClassesPage(),
          ),
        ),
        GoRoute(
          path: RouterNames.viewAnnouncements,
          builder: (context, state) => const Scaffold(),
        ),
        GoRoute(
          path: RouterNames.viewChats,
          builder: (context, state) => const Scaffold(),
        ),
        GoRoute(
          path: RouterNames.viewFiles,
          builder: (context, state) => const Scaffold(),
        ),
      ],
    ),
    GoRoute(
      path: RouterNames.addClass,
      builder: (context, state) => BlocProvider(
        create: (BuildContext context) {
          return sl<CreateClassCubit>();
        },
        child: const CreateClassPage(),
      ),
    ),
    GoRoute(
      path: RouterNames.viewDetailsClass,
      builder: (context, state) {
        final MyClass myClass = state.extra as MyClass;
        return BlocProvider(create: (BuildContext context)=> sl<ClassDetailsCubit>(),
        child: ClassDetailsPage(myClass: myClass));
      },
    ),
  ],
);
