import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/features/auth/presentation/cubit/verify_code_cubit.dart';
import 'package:study_link/features/auth/presentation/cubit/verify_code_state.dart';

import '../components/verify_code_components.dart';

class MobileVerifyCodePage extends StatelessWidget {
  const MobileVerifyCodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            SingleChildScrollView(
              child: Padding(
                padding: EdgeInsetsGeometry.all(20.0),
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
      ),
    );
  }
}
