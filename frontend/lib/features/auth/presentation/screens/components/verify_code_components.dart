import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/core/app_colors.dart';
import 'package:study_link/features/auth/presentation/cubit/verify_code_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/verify_code_state.dart';

class VerifyCodeTitle extends StatelessWidget {
  const VerifyCodeTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          "Verify Your Email",
          style: Theme.of(context).textTheme.titleLarge!,
        ),
        SizedBox(height: 10.0),
        Text(
          "We've sent a 6-digit verification code to your email address.",
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class VerifyCodeForm extends StatefulWidget {
  const VerifyCodeForm({super.key});

  @override
  State<VerifyCodeForm> createState() => _VerifyCodeFormState();
}

class _VerifyCodeFormState extends State<VerifyCodeForm> {
  final TextEditingController _verifyCodeController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _verifyCodeController.dispose();
    super.dispose();
  }

  Future<void> _verifyCode() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    await context.read<VerifyCodeCubit>().verifyCode(
      code: _verifyCodeController.text.trim(),
    );

  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          TextFormField(
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Required";
              }
              if (value.length != 6) {
                return "Code is incorrect";
              }
              return null;
            },
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: "Enter Code",
              hintStyle: TextStyle(color: Theme.of(context).hintColor),
            ),
            controller: _verifyCodeController,
          ),
          const SizedBox(height: 20.0),
          BlocBuilder<VerifyCodeCubit, VerifyCodeState>(
            builder: (BuildContext context, VerifyCodeState state) {
              return Text(
                state.error ?? "",
                style: Theme.of(
                  context,
                ).textTheme.bodyMedium!.copyWith(color: AppColors.error),
              );
            },
          ),
          const SizedBox(height: 10.0),
          BlocBuilder<VerifyCodeCubit, VerifyCodeState>(
            builder: (BuildContext context, VerifyCodeState state) {
              return ElevatedButton(
                onPressed: (state.isLoading)
                    ? null
                    : () {
                        _verifyCode();
                      },
                child: Text("Verify Code"),
              );
            },
          ),
        ],
      ),
    );
  }
}

class VerifyCodeResend extends StatefulWidget {
  const VerifyCodeResend({super.key});

  @override
  State<VerifyCodeResend> createState() => _VerifyCodeResendState();
}

class _VerifyCodeResendState extends State<VerifyCodeResend> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VerifyCodeCubit, VerifyCodeState>(
      builder: (BuildContext context, VerifyCodeState state) {
        return Row(
          children: [
            TextButton(
              onPressed: (state.isLoading || state.counter != 0)
                  ? null
                  : () {
                      context.read<VerifyCodeCubit>().resendCode();
                      context.read<VerifyCodeCubit>().startCounter();
                    },
              child: Text("resend code"),
            ),
            Text((state.counter == 0) ? "" : "resend in ${state.counter}"),
          ],
        );
      },
    );
  }
}
