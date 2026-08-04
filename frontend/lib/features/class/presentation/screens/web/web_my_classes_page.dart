import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_link/core/layout/web_tab_bar.dart';
import 'package:study_link/router/router_names.dart';

import '../../../../../core/layout/app_dialog.dart';
import '../../cubit/my_classes_cubit.dart';
import '../../cubit/my_classes_state.dart';
import '../components/my_classes_page_components.dart';

class WebMyClassesPage extends StatefulWidget {
  const WebMyClassesPage({super.key});

  @override
  State<WebMyClassesPage> createState() => _WebMyClassesPageState();
}

class _WebMyClassesPageState extends State<WebMyClassesPage> {
  bool isSearching = false;
  String selectedFilter = "A-Z";

  final filters = ["A-Z", "Z-A"];

  Future<void> createClass() async {
    final result = await context.push(RouterNames.addClass);
    if (result == true) {
      context.read<MyClassesCubit>().getUserClasses();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: StudyLinkAppBar(
        title: Text("My Classes"),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: FilledButton(
              onPressed: () {
                createClass();
              },
              child: const Text("Create Class"),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: FilledButton(
              onPressed: () {
                rootDialog(
                  context: context,
                  child: JoinClassDialog(
                    joinClass: ({required code}) =>
                        context.read<MyClassesCubit>().joinClass(code: code),
                  ),
                );
              },
              style: FilledButton.styleFrom(
                backgroundColor: colorScheme.secondary,
                foregroundColor: Colors.white, // Text color
              ),
              child: const Text("Join Class"),
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsetsGeometry.symmetric(horizontal: 20, vertical: 15),
        child: Column(
          children: [
            const SizedBox(height: 10.0),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: SearchBar(
                hintText: "search...",
                onChanged: (value) {
                  context.read<MyClassesCubit>().setSearchString(search: value);
                  context.read<MyClassesCubit>().applyFilters();
                },
              ),
            ),
            Expanded(
              child: BlocBuilder<MyClassesCubit, MyClassesState>(
                builder: (BuildContext context, MyClassesState state) {
                  // Loading state
                  if (state.isLoading && state.myClasses.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (!state.isSuccess) {
                    return SizedBox();
                  }

                  // Empty state
                  if (state.myClasses.isEmpty) {
                    return ClassEmptyState(createClass: createClass);
                  }

                  // Content
                  return Padding(
                    padding: EdgeInsetsGeometry.symmetric(horizontal: 60),
                    child: CustomScrollView(
                      slivers: [
                        // Filter bar
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    "${state.myClasses.length} ${state.myClasses.length == 1 ? 'class' : 'classes'}",
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: colorScheme.onSurfaceVariant,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 4,
                                  ),
                                  decoration: BoxDecoration(
                                    color: colorScheme.surfaceContainerHighest
                                        .withValues(alpha: 0.5),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        Icons.sort_rounded,
                                        size: 16,
                                        color: colorScheme.onSurfaceVariant,
                                      ),
                                      const SizedBox(width: 4),
                                      DropdownButtonHideUnderline(
                                        child: DropdownButton<String>(
                                          value: selectedFilter,
                                          isDense: true,
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                          items: filters.map((filter) {
                                            return DropdownMenuItem<String>(
                                              value: filter,
                                              child: Text(
                                                filter,
                                                style: theme.textTheme.bodySmall
                                                    ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.w500,
                                                    ),
                                              ),
                                            );
                                          }).toList(),
                                          onChanged: (value) {
                                            if (value == null) return;

                                            setState(() {
                                              selectedFilter = value;
                                            });
                                            context
                                                .read<MyClassesCubit>()
                                                .setFilterType(type: value);
                                            context
                                                .read<MyClassesCubit>()
                                                .applyFilters();
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        // Class list
                        SliverPadding(
                          padding: const EdgeInsets.fromLTRB(40, 8, 40, 100),
                          sliver: SliverList.separated(
                            itemCount: state.myClasses.length,
                            separatorBuilder: (context, index) =>
                                const SizedBox(height: 8),
                            itemBuilder: (context, index) {
                              final myClass = state.myClasses[index];
                              return ClassCard(
                                myClass: myClass,
                                onTap: () async {
                                  final result = await context.push(
                                    RouterNames.viewDetailsClass,
                                    extra: myClass,
                                  );
                                  if (result == true) {
                                    context
                                        .read<MyClassesCubit>()
                                        .getUserClasses();
                                  }
                                },
                                onAbout: () {
                                  rootDialog(
                                    context: context,
                                    child: InfoClassDialog(
                                      myClass: state.myClasses[index],
                                    ),
                                  );
                                },
                                onLeave: () {
                                  rootDialog(
                                    context: context,
                                    child: LeaveClassDialog(
                                      leaveClass: () => context
                                          .read<MyClassesCubit>()
                                          .leaveClass(
                                            id: state.myClasses[index].id,
                                          ),
                                    ),
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
