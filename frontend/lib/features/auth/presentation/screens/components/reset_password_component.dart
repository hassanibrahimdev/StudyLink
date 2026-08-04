import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/core/app_colors.dart';
import 'package:study_link/features/auth/presentation/cubit/reset_password_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/reset_password_state.dart';

class ResetPasswordTitle extends StatelessWidget {
  const ResetPasswordTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .center,
      children: [
        Text(
          "Create New Password",
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        Text(
          "Choose a strong password to secure your account.",
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class ResetPasswordForm extends StatefulWidget {
  const ResetPasswordForm({super.key, required this.email});

  final String email;

  @override
  State<ResetPasswordForm> createState() => _ResetPasswordFormState();
}

class _ResetPasswordFormState extends State<ResetPasswordForm> {
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final TextEditingController _codeController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  bool _isPasswordHidden = true;
  bool _isConfirmPasswordHidden = true;

  @override
  void initState() {
    super.initState();
    _sendCode();
  }

  Future<void> _sendCode() async {
    await context.read<ResetPasswordCubit>().resendCode(
      email: widget.email.trim(),
    );
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _codeController.dispose();
    super.dispose();
  }

  Future<void> _resetPassword() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    await context.read<ResetPasswordCubit>().resetPassword(
      email: widget.email.trim(),
      password: _passwordController.text.trim(),
      confirmPassword: _confirmPasswordController.text.trim(),
      code: _codeController.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text("Password", style: Theme.of(context).textTheme.bodyMedium!),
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
          const SizedBox(height: 15.0),
          Text("Verify Code", style: Theme.of(context).textTheme.bodyMedium!),
          TextFormField(
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Required";
              }
              return null;
            },
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: "Enter Code",
              hintStyle: TextStyle(color: Theme.of(context).hintColor),
            ),
            controller: _codeController,
          ),
          const SizedBox(height: 15.0),
          Align(
            alignment: .center,
            child: BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
              builder: (context, state) {
                return Text(
                  (state.error.isEmpty) ? "" : state.error,
                  style: Theme.of(
                    context,
                  ).textTheme.bodySmall!.copyWith(color: AppColors.error),
                );
              },
            ),
          ),
          const SizedBox(height: 10.0),
          BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
            builder: (BuildContext context, ResetPasswordState state) {
              return ElevatedButton(
                onPressed: (state.isLoading) ? null : _resetPassword,
                child: Text("Reset Password"),
              );
            },
          ),
          const SizedBox(height: 5.0),
          BlocBuilder<ResetPasswordCubit, ResetPasswordState>(
            builder: (context, state) {
              ResetPasswordCubit cubit = context.read<ResetPasswordCubit>();
              return Row(
                children: [
                  TextButton(
                    onPressed: (state.counter == 0)
                        ? () async {
                            await cubit.resendCode(email: widget.email);
                            cubit.startCounter();
                          }
                        : null,
                    child: Text("resend code"),
                  ),
                  Text(
                    (state.counter == 0) ? "" : "resend in ${state.counter}",
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
