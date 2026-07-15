import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/features/auth/presentation/cubit/verify_code_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/verify_code_state.dart';
import 'package:study_link/features/auth/presentation/screens/components/verify_code_components.dart';

class WebVerifyCodePage extends StatelessWidget {
  const WebVerifyCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Stack(
        children: [
          Align(
            alignment: .center,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 50.0, vertical: 30.0),
              width: 700,
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surface,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                children: [
                  const VerifyCodeTitle(),
                  const SizedBox(height: 20.0),
                  const VerifyCodeForm(),
                  const SizedBox(height: 5.0),
                  const VerifyCodeResend(),
                ],
              ),
            ),
          ),
          BlocBuilder<VerifyCodeCubit, VerifyCodeState>(
            builder: (BuildContext context, VerifyCodeState state) {
              return (state.isLoading)
                  ? const Center(child: CircularProgressIndicator())
                  : const SizedBox();
            },
          ),
        ],
      ),
    );
  }
}
