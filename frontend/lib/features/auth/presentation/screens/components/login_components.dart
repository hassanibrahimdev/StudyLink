import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_link/features/auth/presentation/cubit/login_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/login_state.dart';

import '../../../../../core/app_colors.dart';
import '../../../../../router/router_names.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController _emailOrUsernameController =
      TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool _hidePass = true;

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    await context.read<LoginCubit>().login(
      emailOrUsername: _emailOrUsernameController.text.trim(),
      password: _passwordController.text.trim(),
    );
  }

  @override
  void dispose() {
    _emailOrUsernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Email or Username",
            style: Theme.of(context).textTheme.bodyMedium!,
          ),
          TextFormField(
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Required";
              }
              return null;
            },
            keyboardType: TextInputType.name,
            decoration: InputDecoration(
              hintText: "Email or Username",
              hintStyle: TextStyle(color: Theme.of(context).hintColor),
              prefixIcon: Icon(
                Icons.person_outline,
                color: Theme.of(context).hintColor,
              ),
            ),
            controller: _emailOrUsernameController,
          ),
          const SizedBox(height: 15.0),
          Text("Password", style: Theme.of(context).textTheme.bodyMedium!),
          TextFormField(
            obscureText: _hidePass,
            obscuringCharacter: "*",
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Required";
              }
              return null;
            },
            keyboardType: TextInputType.name,
            decoration: InputDecoration(
              hintText: "********",
              hintStyle: TextStyle(color: Theme.of(context).hintColor),
              prefixIcon: Icon(
                Icons.lock_outline,
                color: Theme.of(context).hintColor,
              ),
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    _hidePass = !_hidePass;
                  });
                },
                icon: Icon(
                  (_hidePass) ? Icons.visibility : Icons.visibility_off,
                  color: Colors.black,
                ),
              ),
            ),
            controller: _passwordController,
          ),
          const SizedBox(height: 5.0),
          Align(
            alignment: AlignmentGeometry.topRight,
            child: TextButton(
              onPressed: () {
                context.go(RouterNames.forgetPassword);
              },
              child: Text("Forget Password?"),
            ),
          ),
          const SizedBox(height: 20.0),
          BlocBuilder<LoginCubit, LoginState>(
            builder: (context, state) {
              return (state is LoginFailure)
                  ? Align(
                      alignment: AlignmentGeometry.center,
                      child: Text(
                        state.error,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.error,
                        ),
                      ),
                    )
                  : const SizedBox();
            },
          ),
          const SizedBox(height: 10.0),
          BlocBuilder<LoginCubit, LoginState>(
            builder: (BuildContext context, LoginState state) {
              return ElevatedButton(
                onPressed: (state is LoginLoading)
                    ? null
                    : () {
                        _login();
                      },
                child: Text("Login"),
              );
            },
          ),
        ],
      ),
    );
  }
}

class LoginNoAccount extends StatelessWidget {
  const LoginNoAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: Theme.of(context).textTheme.bodyMedium,
        children: [
          const TextSpan(text: "Don't have an account? "),
          TextSpan(
            text: "Sign up",
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                context.go(RouterNames.signup);
              },
          ),
        ],
      ),
    );
  }
}
