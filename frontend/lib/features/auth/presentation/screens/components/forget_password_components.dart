import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_link/features/auth/presentation/cubit/reset_password_cubit.dart';
import 'package:study_link/features/auth/presentation/screens/pages/reset_password_page.dart';

import '../../../../../core/components.dart';
import '../../../../../core/injection_container.dart';
import '../../../../../router/router_names.dart';

AppBar forgetPasswordAppBar(BuildContext context) {
  return AppBar(
    leading: IconButton(
      onPressed: () {
        context.go(RouterNames.login);
      },
      icon: Icon(Icons.arrow_back_ios_new),
    ),
    title: CustomAppBar(),
  );
}

Column forgetPasswordTitle(BuildContext context) {
  return Column(
    children: [
      Text(
        "Forget Your Password?",
        style: Theme.of(context).textTheme.headlineMedium,
        textAlign: .center,
      ),
      Text(
        "Enter your email address and we'll send you a verification code to reset your password.",
        style: Theme.of(context).textTheme.bodyMedium,
        textAlign: .center,
      ),
    ],
  );
}

class ForgetPasswordForm extends StatefulWidget {
  const ForgetPasswordForm({super.key});

  @override
  State<ForgetPasswordForm> createState() => _ForgetPasswordFormState();
}

class _ForgetPasswordFormState extends State<ForgetPasswordForm> {
  final TextEditingController _emailController = TextEditingController();

  final _formKey = GlobalKey<FormState>();

  void _next() {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    String email = _emailController.text.trim();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => BlocProvider(
          create: (BuildContext context) => sl<ResetPasswordCubit>(),
          child: ResetPasswordPage(email: email),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text("Email", style: Theme.of(context).textTheme.bodyMedium!),
          TextFormField(
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Required";
              }
              return null;
            },
            keyboardType: TextInputType.name,
            decoration: InputDecoration(
              hintText: "e.g. alex@example.com",
              hintStyle: TextStyle(color: Theme.of(context).hintColor),
              prefixIcon: Icon(
                Icons.email_outlined,
                color: Theme.of(context).hintColor,
              ),
            ),
            controller: _emailController,
          ),
          const SizedBox(height: 30.0),
          ElevatedButton(onPressed: _next, child: Text("Next")),
        ],
      ),
    );
  }
}
