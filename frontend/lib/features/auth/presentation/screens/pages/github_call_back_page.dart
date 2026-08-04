import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_link/features/auth/presentation/cubit/github_call_back_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/github_call_back_state.dart';
import 'package:study_link/router/router_names.dart';

class GithubCallBackPage extends StatefulWidget {
  const GithubCallBackPage({super.key, required this.uri});
  final Uri uri;
  @override
  State<GithubCallBackPage> createState() => _GithubCallBackPageState();
}

class _GithubCallBackPageState extends State<GithubCallBackPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _handleCallback(widget.uri);
    });
  }
  Future<void> _handleCallback(Uri uri) async {
    final code = uri.queryParameters["code"];

    if (code == null) {
      context.go(RouterNames.signup);
      return;
    }

    await context
        .read<GithubCallBackCubit>()
        .githubSignIn(code: code);
  }


  @override
  Widget build(BuildContext context) {
    return BlocListener<GithubCallBackCubit, GithubCallBackState>(
      listener: (BuildContext context, GithubCallBackState state) {
        if (state.isSuccess) {
          context.go(RouterNames.viewClass);
        }
        if (state.error.isNotEmpty) {
          context.go(RouterNames.signup, extra: state.error.toString());
        }
      },
      child: const Scaffold(body: Center(child: CircularProgressIndicator())),
    );
  }
}
