import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_link/features/auth/presentation/cubit/google_call_back_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/google_call_back_state.dart';
import 'package:study_link/router/router_names.dart';

class GoogleCallBackPage extends StatefulWidget {
  const GoogleCallBackPage({super.key});

  @override
  State<GoogleCallBackPage> createState() => _GoogleCallBackPageState();
}

class _GoogleCallBackPageState extends State<GoogleCallBackPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _handleCallback();
  }

  Future<void> _handleCallback() async {
    final uri = Uri.base;
    final code = uri.queryParameters['code'];

    if (code == null) {
      return;
    }

    await context.read<GoogleCallBackCubit>().googleCallback(code: code);
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<GoogleCallBackCubit, GoogleCallBackState>(
      listener: (BuildContext context, GoogleCallBackState state) {
        if (state.isError) {
          context.go(RouterNames.signup);
        }
        if(state.isSuccess){
          context.go(RouterNames.viewClass);
        }
      },
      child: const Scaffold(body: Center(child: CircularProgressIndicator())),
    );
  }
}
