import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/create_class_cubit.dart';
import '../../cubit/create_class_state.dart';
import '../components/create_class_page_components.dart';

class WebCreateClassPage extends StatelessWidget {
  const WebCreateClassPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(title: CreateClassAppBarTitle(theme: theme)),
      body: Stack(
        children: [
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  // Responsive width: max 600px, with proportional padding
                  final maxWidth = constraints.maxWidth > 700
                      ? 600.0
                      : constraints.maxWidth * 0.85;

                  return Center(
                    child: SizedBox(
                      width: maxWidth,
                      child: Column(
                        children: [
                          // Illustration/header card
                          const CreateClassHeaderSection(),
                          const SizedBox(height: 32),

                          // Form card
                          Card(
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                              side: BorderSide(
                                color: colorScheme.outlineVariant.withValues(
                                  alpha: 0.5,
                                ),
                              ),
                            ),
                            child: const Padding(
                              padding: EdgeInsets.all(32),
                              child: CreateClassForm(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // Loading overlay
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
