import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/core/components.dart';
import 'package:study_link/features/auth/presentation/cubit/login_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/login_state.dart';
import 'package:study_link/features/auth/presentation/screens/components/login_components.dart';

class WebLoginPage extends StatelessWidget {
  const WebLoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                const CustomAppBar(),
                const SizedBox(height: 50.0),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 25.0,
                    vertical: 30.0,
                  ),
                  width: 700,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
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
                            .googleSignInWeb,
                        githubSignIn: context
                            .read<LoginCubit>()
                            .githubSignIn,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          BlocBuilder<LoginCubit, LoginState>(
            builder: (BuildContext context, LoginState state) {
              return (state is LoginLoading)
                  ? const Center(child: CircularProgressIndicator())
                  : const SizedBox();
            },
          ),
        ],
      ),
    );
  }
}
