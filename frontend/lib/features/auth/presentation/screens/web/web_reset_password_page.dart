import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_link/core/components.dart';
import 'package:study_link/features/auth/presentation/cubit/reset_password_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/reset_password_state.dart';
import 'package:study_link/features/auth/presentation/screens/components/reset_password_component.dart';
import 'package:study_link/router/router_names.dart';

class WebResetPasswordPage extends StatefulWidget {
  const WebResetPasswordPage({super.key, required this.email});

  final String email;

  @override
  State<WebResetPasswordPage> createState() => _WebResetPasswordPageState();
}

class _WebResetPasswordPageState extends State<WebResetPasswordPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ResetPasswordCubit, ResetPasswordState>(
      listener: (BuildContext context, ResetPasswordState state) {
        if (state.isSuccess) {
          context.go(RouterNames.login);
        }
      },
      child: Scaffold(
        appBar: AppBar(title: CustomAppBar()),
        body: Center(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 25.0, vertical: 30.0),
            width: 700,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surface,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Stack(
              children: [
                SingleChildScrollView(
                  child: Column(
                    children: [
                      const ResetPasswordTitle(),
                      const SizedBox(height: 10.0),
                      ResetPasswordForm(email: widget.email),
                    ],
                  ),
                ),
                BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
                  builder: (context, state) {
                    return (state.isLoading)
                        ? const Center(child: CircularProgressIndicator())
                        : SizedBox();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
