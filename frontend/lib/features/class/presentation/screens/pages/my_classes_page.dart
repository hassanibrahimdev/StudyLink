import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/core/layout/app_dialog.dart';
import 'package:study_link/features/class/presentation/cubit/my_classes_cubit.dart';
import 'package:study_link/features/class/presentation/cubit/my_classes_state.dart';
import 'package:study_link/features/class/presentation/screens/mobile/mobile_my_classes_page.dart';
import 'package:study_link/features/class/presentation/screens/web/web_my_classes_page.dart';

class MyClassesPage extends StatefulWidget {
  const MyClassesPage({super.key});

  @override
  State<MyClassesPage> createState() => _MyClassesPageState();
}

class _MyClassesPageState extends State<MyClassesPage> {
  @override
  void initState() {
    super.initState();
    context.read<MyClassesCubit>().getUserClasses();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<MyClassesCubit, MyClassesState>(
      listener: (BuildContext context, MyClassesState state) {
        if (state.error.isNotEmpty) {
          rootDialog(
            context: context,
            child: ErrorDialog(error: state.error),
          );
        }
      },
      child: (kIsWeb) ? const WebMyClassesPage() : const MobileMyClassesPage(),
    );
  }
}
