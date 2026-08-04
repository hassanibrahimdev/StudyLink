import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/core/components.dart';
import 'package:study_link/features/auth/presentation/cubit/login_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/login_state.dart';
import 'package:study_link/features/auth/presentation/screens/components/login_components.dart';

class MobileLoginPage extends StatelessWidget {
  const MobileLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsetsGeometry.only(top: 20.0),
          child: Stack(
            children: [
              SingleChildScrollView(
                child: Column(
                  children: [
                    const CustomAppBar(),
                    const SizedBox(height: 50.0),
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        crossAxisAlignment: .start,
                        children: [
                          Text(
                            "Welcome Back",
                            style: Theme.of(context).textTheme.titleLarge!,
                          ),
                          const SizedBox(height: 10.0),
                          Text(
                            "Sign in to continue your learning journey.",
                            style: Theme.of(context).textTheme.bodyMedium!,
                          ),
                          const SizedBox(height: 20.0),

                          const LoginForm(),
                          const SizedBox(height: 10.0),
                          const LoginNoAccount(),
                          RegistrationServices(
                            googleSignIn: context
                                .read<LoginCubit>()
                                .googleSignInMobile,
                            githubSignIn: context
                                .read<LoginCubit>()
                                .githubSignIn,
                          ),
                          const SizedBox(height: 20.0),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              BlocBuilder<LoginCubit, LoginState>(
                builder: (context, state) {
                  return (state is LoginLoading)
                      ? const Center(child: CircularProgressIndicator())
                      : const SizedBox();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
