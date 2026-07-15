import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/features/auth/presentation/cubit/sign_up_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/sign_up_state.dart';
import 'package:study_link/features/auth/presentation/screens/components/sign_up_components.dart';

import '../../../../../core/components.dart';

class WebSignUpPage extends StatefulWidget {
  const WebSignUpPage({super.key});

  @override
  State<WebSignUpPage> createState() => _WebSignUpPageState();
}

class _WebSignUpPageState extends State<WebSignUpPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme
          .of(context)
          .scaffoldBackgroundColor,
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.all(25.0),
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
                    color: Theme
                        .of(context)
                        .colorScheme
                        .surface,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    crossAxisAlignment: .start,
                    children: [
                      Text(
                        "Create Your Account",
                        style: Theme
                            .of(context)
                            .textTheme
                            .titleLarge!,
                      ),
                      const SizedBox(height: 10.0),
                      Text(
                        "Join thousands of students and start learning together today.",
                        style: Theme
                            .of(context)
                            .textTheme
                            .bodyMedium!,
                      ),
                      const SizedBox(height: 20.0),
                      const SignUpForm(),
                      const SizedBox(height: 10.0,),
                      const SignUpHaveAccount(),
                      RegistrationServices(
                        googleSignIn: context.read<SignUpCubit>().googleSignIn,),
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
    );
  }
}
