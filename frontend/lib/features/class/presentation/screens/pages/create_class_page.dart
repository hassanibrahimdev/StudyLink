import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_link/core/layout/app_dialog.dart';
import 'package:study_link/features/class/presentation/cubit/create_class_cubit.dart';
import 'package:study_link/features/class/presentation/cubit/create_class_state.dart';
import 'package:study_link/features/class/presentation/screens/mobile/mobile_create_class_page.dart';
import 'package:study_link/features/class/presentation/screens/web/web_create_class_page.dart';

class CreateClassPage extends StatefulWidget {
  const CreateClassPage({super.key});

  @override
  State<CreateClassPage> createState() => _CreateClassPageState();
}

class _CreateClassPageState extends State<CreateClassPage> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<CreateClassCubit, CreateClassState>(
      listener: (context, state) {
        if (state.isSuccess) {
          context.pop(true);
        }
        if (state.error.isNotEmpty) {
          rootDialog(
            context: context,
            child: ErrorDialog(error: state.error),
          );
        }
      },
      child: (kIsWeb)
          ? const WebCreateClassPage()
          : const MobileCreateClassPage(),
    );
  }
}
