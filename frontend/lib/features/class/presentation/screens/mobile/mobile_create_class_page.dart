import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/create_class_cubit.dart';
import '../../cubit/create_class_state.dart';
import '../components/create_class_page_components.dart';

class MobileCreateClassPage extends StatelessWidget {
  const MobileCreateClassPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(title: CreateClassAppBarTitle(theme: theme)),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              vertical: 24.0,
              horizontal: 20.0,
            ),
            child: Column(
              children: [
                const CreateClassHeaderSection(),
                const SizedBox(height: 28),
                const CreateClassForm(),
              ],
            ),
          ),

          BlocBuilder<CreateClassCubit, CreateClassState>(
            builder: (BuildContext context, CreateClassState state) {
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
