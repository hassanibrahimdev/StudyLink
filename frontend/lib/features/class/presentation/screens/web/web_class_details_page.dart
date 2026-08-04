import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/features/class/domain/entities/my_class.dart';

import '../../../../../core/layout/app_dialog.dart';
import '../../../domain/entities/content_category.dart';
import '../../cubit/class_details_cubit.dart';
import '../../cubit/class_details_state.dart';
import '../components/class_details_page_component.dart';

class WebClassDetailsPage extends StatefulWidget {
  const WebClassDetailsPage({super.key, required this.myClass});

  final MyClass myClass;

  @override
  State<WebClassDetailsPage> createState() => _WebClassDetailsPageState();
}

class _WebClassDetailsPageState extends State<WebClassDetailsPage> {
  bool isSearching = false;

  @override
  void initState() {
    super.initState();
    context.read<ClassDetailsCubit>().getContentCategory(id: widget.myClass.id);
    context.read<ClassDetailsCubit>().getStudentInfo(
      classId: widget.myClass.id,
    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final cubit = context.read<ClassDetailsCubit>();

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 72,
        titleSpacing: 24,
        title: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.myClass.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (widget.myClass.description?.isNotEmpty ?? false)
                    Text(
                      widget.myClass.description!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 32),

            // Search
            SizedBox(
              width: 280,
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search...",
                  prefixIcon: const Icon(Icons.search),
                  isDense: true,
                  filled: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onChanged: (value) {
                  cubit.setSearchString(string: value);
                  cubit.applySearch();
                },
              ),
            ),
          ],
        ),
        actions: [
          FilledButton.tonalIcon(
            onPressed: () {
              rootDialog(
                context: context,
                child: InfoClassDialog(myClass: widget.myClass),
              );
            },
            icon: const Icon(Icons.info_outline),
            label: const Text("About"),
          ),

          const SizedBox(width: 8),

          FilledButton.tonalIcon(
            onPressed: () {
              // Navigate to settings
            },
            icon: const Icon(Icons.settings_outlined),
            label: const Text("Settings"),
          ),

          const SizedBox(width: 12),

          PopupMenuButton<String>(
            position: PopupMenuPosition.under,
            onSelected: (value) {
              switch (value) {
                case "members":
                  break;

                case "requests":
                  break;

                case "leave":
                  rootDialog(
                    context: context,
                    child: LeaveClassDialog(
                      leaveClass: () => cubit.leaveClass(id: widget.myClass.id),
                    ),
                  );
                  break;
              }
            },
            itemBuilder: (_) => [
              const PopupMenuItem(
                value: "members",
                child: Row(
                  children: [
                    Icon(Icons.people_outline),
                    SizedBox(width: 12),
                    Text("Members"),
                  ],
                ),
              ),
              const PopupMenuItem(
                value: "requests",
                child: Row(
                  children: [
                    Icon(Icons.group_add_outlined),
                    SizedBox(width: 12),
                    Text("Join Requests"),
                  ],
                ),
              ),
              PopupMenuDivider(),
              PopupMenuItem(
                value: "leave",
                child: Row(
                  children: [
                    Icon(Icons.logout, color: colorScheme.error),
                    const SizedBox(width: 12),
                    Text(
                      "Leave Class",
                      style: TextStyle(color: colorScheme.error),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(width: 12),
        ],
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 20.0, vertical: 15.0),
        child: BlocBuilder<ClassDetailsCubit, ClassDetailsState>(
          builder: (BuildContext context, ClassDetailsState state) {
            List<ContentCategory> categories = [];
            if (state.isLoading) {
              return Center(child: CircularProgressIndicator());
            }
            if (state.categories.isNotEmpty) {
              categories = state.categories;
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Categories",
                  style: Theme.of(context).textTheme.titleLarge,
                ),

                const SizedBox(height: 12),

                Expanded(
                  child: GridView.builder(
                    itemCount: categories.length + 1,
                    gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      maxCrossAxisExtent: 300,
                      childAspectRatio: 1.3,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 16,
                    ),
                    itemBuilder: (context, index) {
                      if (index == categories.length) {
                        return ClassCreateCategoryCard(
                          id: widget.myClass.id,
                          student: state.student,
                          create:
                              ({
                                required classId,
                                required description,
                                required name,
                              }) async => await cubit.createCategory(
                                classId: classId,
                                name: name,
                                description: description,
                              ),
                          getContentCategory: () =>
                              cubit.getContentCategory(id: widget.myClass.id),
                        );
                      }

                      final category = categories[index];

                      return ClassCategoryCard(category: category);
                    },
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
