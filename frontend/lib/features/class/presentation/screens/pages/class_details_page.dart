import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_link/core/layout/app_dialog.dart';
import 'package:study_link/features/class/domain/entities/my_class.dart';
import 'package:study_link/features/class/presentation/cubit/class_details_cubit.dart';
import 'package:study_link/features/class/presentation/cubit/class_details_state.dart';
import 'package:study_link/features/class/presentation/screens/mobile/mobile_class_details_page.dart';
import 'package:study_link/features/class/presentation/screens/web/web_class_details_page.dart';

class ClassDetailsPage extends StatefulWidget {
  const ClassDetailsPage({super.key, required this.myClass});

  final MyClass myClass;

  @override
  State<ClassDetailsPage> createState() => _ClassDetailsPageState();
}

class _ClassDetailsPageState extends State<ClassDetailsPage> {
  @override
  Widget build(BuildContext context) {
    return BlocListener<ClassDetailsCubit, ClassDetailsState>(
      listener: (BuildContext context, ClassDetailsState state) {
        if (state.isLeaved) {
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
          ? WebClassDetailsPage(myClass: widget.myClass)
          : MobileClassDetailsPage(myClass: widget.myClass),
    );
  }
}
