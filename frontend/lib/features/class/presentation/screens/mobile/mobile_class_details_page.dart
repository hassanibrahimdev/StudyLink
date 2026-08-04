import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/core/layout/app_dialog.dart';
import 'package:study_link/features/class/domain/entities/content_category.dart';
import 'package:study_link/features/class/domain/entities/my_class.dart';
import 'package:study_link/features/class/presentation/cubit/class_details_cubit.dart';
import 'package:study_link/features/class/presentation/cubit/class_details_state.dart';

import '../components/class_details_page_component.dart';

class MobileClassDetailsPage extends StatefulWidget {
  const MobileClassDetailsPage({super.key, required this.myClass});

  final MyClass myClass;

  @override
  State<MobileClassDetailsPage> createState() => _MobileClassDetailsPageState();
}

class _MobileClassDetailsPageState extends State<MobileClassDetailsPage> {
  bool isSearching = false;
  final TextEditingController _searchController = TextEditingController();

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
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final cubit = context.read<ClassDetailsCubit>();
    return Scaffold(
      appBar: AppBar(
        title: isSearching
            ? SizedBox(
                height: kToolbarHeight,
                child: Center(
                  child: TextField(
                    autofocus: true,
                    decoration: const InputDecoration(
                      hintText: 'Search...',
                      isDense: true,
                      border: InputBorder.none,
                    ),
                    controller: _searchController,
                  ),
                ),
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.myClass.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.bodyLarge,
                  ),
                  if (widget.myClass.description != null &&
                      widget.myClass.description!.isNotEmpty)
                    Text(
                      widget.myClass.description!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall,
                    ),
                ],
              ),
        actions: [
          IconButton(
            icon: Icon(isSearching ? Icons.close : Icons.search),
            onPressed: () {
              setState(() {
                isSearching = !isSearching;
              });
            },
          ),
          PopupMenuButton<String>(
            icon: Icon(
              Icons.more_vert_rounded,
              color: colorScheme.onSurfaceVariant,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            position: PopupMenuPosition.under,
            onSelected: (value) {
              switch (value) {
                case "leave":
                  rootDialog(
                    context: context,
                    child: LeaveClassDialog(
                      leaveClass: () => context
                          .read<ClassDetailsCubit>()
                          .leaveClass(id: widget.myClass.id),
                    ),
                  );
                  break;
                case "about":
                  rootDialog(
                    context: context,
                    child: InfoClassDialog(myClass: widget.myClass),
                  );
                  break;
                case "join-request":
                  //TODO: Nav to join request page
                  break;
                case "setting":
                  //TODO: nav to ClassSettingsPage
                  break;
                case "classmates":
                  //TODO: nav to Classmates page
                  break;
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: "classmates",
                child: Row(
                  children: [
                    Icon(
                      Icons.people_outline,
                      size: 20,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 12),
                    const Text("Classmates"),
                  ],
                ),
              ),
              PopupMenuItem(
                value: "join-request",
                enabled: false,
                child: Row(
                  children: [
                    Icon(
                      Icons.people_outline_outlined,
                      size: 20,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 12),
                    const Text("Join requests"),
                  ],
                ),
              ),
              PopupMenuItem(
                value: "setting",
                child: Row(
                  children: [
                    Icon(
                      Icons.settings_outlined,
                      size: 20,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 12),
                    const Text("Settings"),
                  ],
                ),
              ),
              PopupMenuItem(
                value: "about",
                child: Row(
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      size: 20,
                      color: colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(width: 12),
                    const Text("About"),
                  ],
                ),
              ),
              PopupMenuItem(
                value: "leave",
                child: Row(
                  children: [
                    Icon(
                      Icons.exit_to_app_rounded,
                      size: 20,
                      color: colorScheme.error,
                    ),
                    const SizedBox(width: 12),
                    Text("Leave", style: TextStyle(color: colorScheme.error)),
                  ],
                ),
              ),
            ],
          ),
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
            if (state.error.isNotEmpty) {
              return Center(
                child: Text(
                  state.error,
                  style: TextStyle(color: colorScheme.error),
                ),
              );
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
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1.3,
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
