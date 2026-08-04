import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_link/features/auth/presentation/cubit/sign_up_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/sign_up_state.dart';
import 'package:study_link/features/auth/presentation/screens/mobile/mobile_sign_up_page.dart';
import 'package:study_link/features/auth/presentation/screens/pages/verify_code_page.dart';
import 'package:study_link/features/auth/presentation/screens/web/web_sign_up_page.dart';
import 'package:study_link/router/router_names.dart';

import '../../../../../core/injection_container.dart';
import '../../cubit/verify_code_cubit.dart';

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key, this.error});

  final String? error;

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (widget.error != null) {
      context.read<SignUpCubit>().setError(error: widget.error ?? "");
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SignUpCubit, SignUpState>(
      listener: (BuildContext context, SignUpState state) {
        if (state is SignUpSuccessViaEmail) {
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
        if (state is SignUpSuccess) {
          context.go(RouterNames.viewClass);
        }
      },
      child: (kIsWeb) ? WebSignUpPage() : MobileSignUpPage(),
    );
  }
}
