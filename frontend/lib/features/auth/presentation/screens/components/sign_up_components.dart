import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_link/core/app_colors.dart';
import 'package:study_link/features/auth/presentation/cubit/sign_up_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/sign_up_state.dart';
import 'package:study_link/router/router_names.dart';

class SignUpForm extends StatefulWidget {
  const SignUpForm({super.key});

  @override
  State<SignUpForm> createState() => _SignUpFormState();
}

class _SignUpFormState extends State<SignUpForm> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool _isPasswordHidden = true;
  bool _isConfirmPasswordHidden = true;

  void _createAccount() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    await context.read<SignUpCubit>().createAccount(
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      username: _usernameController.text.trim(),
      email: _emailController.text.trim(),
      password: _passwordController.text.trim(),
      confirmPassword: _confirmPasswordController.text.trim(),
    );
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            "First Name",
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
              hintText: "John",
              hintStyle: TextStyle(color: Theme.of(context).hintColor),
            ),
            controller: _firstNameController,
          ),

          const SizedBox(height: 15.0),
          Text(
            "Last Name",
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
              hintText: "Doe",
              hintStyle: TextStyle(color: Theme.of(context).hintColor),
            ),
            controller: _lastNameController,
          ),
          const SizedBox(height: 15.0),
          Text(
            "Username",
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
              hintText: "JohnDoe86",
              hintStyle: TextStyle(color: Theme.of(context).hintColor),
              prefixIcon: Icon(
                Icons.person_outline,
                color: Theme.of(context).hintColor,
              ),
            ),
            controller: _usernameController,
          ),
          const SizedBox(height: 15.0),
          Text(
            "Email",
            style: Theme.of(context).textTheme.bodyMedium!,
          ),
          TextFormField(
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Required";
              }
              return null;
            },
            keyboardType: TextInputType.emailAddress,
            decoration: InputDecoration(
              hintText: "John@example.com",
              hintStyle: TextStyle(color: Theme.of(context).hintColor),
              prefixIcon: Icon(
                Icons.email_outlined,
                color: Theme.of(context).hintColor,
              ),
            ),
            controller: _emailController,
          ),
          const SizedBox(height: 15.0),
          Text(
            "Password",
            style: Theme.of(context).textTheme.bodyMedium!,
          ),
          TextFormField(
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Required";
              }
              if (value.trim().length < 8) {
                return "Password length should be greater than 8";
              }
              return null;
            },
            obscureText: _isPasswordHidden,
            keyboardType: TextInputType.visiblePassword,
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
                    _isPasswordHidden = !_isPasswordHidden;
                  });
                },
                icon: Icon(
                  (_isPasswordHidden) ? Icons.visibility : Icons.visibility_off,
                  color: Colors.black,
                ),
              ),
            ),
            controller: _passwordController,
          ),
          const SizedBox(height: 15.0),
          Text(
            "Confirm Password",
            style: Theme.of(context).textTheme.bodyMedium!,
          ),
          TextFormField(
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Required";
              }
              if (_passwordController.text.trim() != value.trim()) {
                return "Must match password";
              }
              return null;
            },
            obscureText: _isConfirmPasswordHidden,
            keyboardType: TextInputType.visiblePassword,
            decoration: InputDecoration(
              hintText: "********",
              hintStyle: TextStyle(color: Theme.of(context).hintColor),
              prefixIcon: Icon(
                Icons.lock_reset_outlined,
                color: Theme.of(context).hintColor,
              ),
              suffixIcon: IconButton(
                onPressed: () {
                  setState(() {
                    _isConfirmPasswordHidden = !_isConfirmPasswordHidden;
                  });
                },
                icon: Icon(
                  (_isConfirmPasswordHidden)
                      ? Icons.visibility
                      : Icons.visibility_off,
                  color: Colors.black,
                ),
              ),
            ),
            controller: _confirmPasswordController,
          ),
          const SizedBox(height: 20.0),
          BlocBuilder<SignUpCubit, SignUpState>(
            builder: (context, state) {
              return (state is SignUpFailure)
                  ? Text(
                      state.error,
                      style: Theme.of(
                        context,
                      ).textTheme.bodyMedium?.copyWith(color: AppColors.error),
                    )
                  : const SizedBox();
            },
          ),
          const SizedBox(height: 10.0),
          BlocBuilder<SignUpCubit, SignUpState>(
            builder: (BuildContext context, SignUpState state) {
              return ElevatedButton(
                onPressed: (state is SignUpLoading)
                    ? null
                    : () {
                        _createAccount();
                      },
                child: Text("Create Account"),
              );
            },
          ),
        ],
      ),
    );
  }
}

class SignUpHaveAccount extends StatelessWidget {
  const SignUpHaveAccount({super.key});

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        style: Theme.of(context).textTheme.bodyMedium,
        children: [
          const TextSpan(
            text: "Already have an account? ",
          ),
          TextSpan(
            text: "Log in",
            style: TextStyle(
              color: Theme.of(context).colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                context.go(RouterNames.login);
              },
          ),
        ],
      ),
    );
  }
}
