import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/components.dart';
import '../../cubit/sign_up_cubit.dart';
import '../../cubit/sign_up_state.dart';
import '../components/sign_up_components.dart';

class MobileSignUpPage extends StatefulWidget {
  const MobileSignUpPage({super.key});

  @override
  State<MobileSignUpPage> createState() => _MobileSignUpPageState();
}

class _MobileSignUpPageState extends State<MobileSignUpPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Padding(
          padding: EdgeInsetsGeometry.only(top: 20.0),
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
                            "Create Your Account",
                            style: Theme.of(context).textTheme.titleLarge!,
                          ),
                          const SizedBox(height: 10.0),
                          Text(
                            "Join thousands of students and start learning together today.",
                            style: Theme.of(context).textTheme.bodyMedium!,
                          ),
                          const SizedBox(height: 20.0),
                          const SignUpForm(),
                          const SizedBox(height: 10.0),
                          const SignUpHaveAccount(),
                          RegistrationServices(
                            googleSignIn: context
                                .read<SignUpCubit>()
                                .googleSignInMobile,
                            githubSignIn: context
                                .read<SignUpCubit>()
                                .githubSignIn,
                          ),
                          const SizedBox(height: 20.0),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              BlocBuilder<SignUpCubit, SignUpState>(
                builder: (context, state) {
                  return (state is SignUpLoading)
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
