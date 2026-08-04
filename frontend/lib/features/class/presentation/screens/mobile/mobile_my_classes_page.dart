import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:study_link/features/class/presentation/cubit/my_classes_cubit.dart';
import 'package:study_link/features/class/presentation/cubit/my_classes_state.dart';
import 'package:study_link/features/class/presentation/screens/components/my_classes_page_components.dart';
import 'package:study_link/router/router_names.dart';

import '../../../../../core/layout/app_dialog.dart';

class MobileMyClassesPage extends StatefulWidget {
  const MobileMyClassesPage({super.key});

  @override
  State<MobileMyClassesPage> createState() => _MobileMyClassesPageState();
}

class _MobileMyClassesPageState extends State<MobileMyClassesPage> {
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
      appBar: AppBar(
        title: AnimatedSwitcher(
          duration: const Duration(milliseconds: 250),
          transitionBuilder: (child, animation) =>
              FadeTransition(opacity: animation, child: child),
          child: isSearching
              ? _buildSearchField(context)
              : Text(
                  "My Classes",
                  key: const ValueKey('title'),
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
        ),
        actions: [
          if (!isSearching)
            IconButton(
              onPressed: () {
                setState(() {
                  isSearching = !isSearching;
                });
              },
              icon: const Icon(Icons.search_rounded),
              tooltip: 'Search classes',
            ),
          PopupMenuButton<String>(
            icon: const Icon(Icons.more_vert_rounded),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            position: PopupMenuPosition.under,
            onSelected: (value) {
              switch (value) {
                case 'create':
                  createClass();
                  break;
                case 'join':
                  rootDialog(
                    context: context,
                    child: JoinClassDialog(
                      joinClass: ({required code}) =>
                          context.read<MyClassesCubit>().joinClass(code: code),
                    ),
                  );
                  break;
              }
            },
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'create',
                child: Row(
                  children: [
                    Icon(Icons.add_rounded, color: colorScheme.primary),
                    const SizedBox(width: 12),
                    const Text('Create Class'),
                  ],
                ),
              ),
              PopupMenuItem(
                value: 'join',
                child: Row(
                  children: [
                    Icon(Icons.group_add_rounded, color: colorScheme.primary),
                    const SizedBox(width: 12),
                    const Text('Join Class'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => createClass(),
        icon: const Icon(Icons.add_rounded),
        label: const Text("New Class"),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await context.read<MyClassesCubit>().getUserClasses();
        },
        child: BlocBuilder<MyClassesCubit, MyClassesState>(
          builder: (BuildContext context, MyClassesState state) {
            if(!state.isSuccess){
              return const Center(child: CircularProgressIndicator(),);
            }
            // Empty state
            if (state.myClasses.isEmpty) {
              return ClassEmptyState(createClass: createClass);
            }

            // Content
            return Stack(
              children: [
                CustomScrollView(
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
                                      borderRadius: BorderRadius.circular(12),
                                      items: filters.map((filter) {
                                        return DropdownMenuItem<String>(
                                          value: filter,
                                          child: Text(
                                            filter,
                                            style: theme.textTheme.bodySmall
                                                ?.copyWith(
                                                  fontWeight: FontWeight.w500,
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
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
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
                                context.read<MyClassesCubit>().getUserClasses();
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
                                  leaveClass: () =>
                                      context.read<MyClassesCubit>().leaveClass(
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
                (state.isLoading)
                    ? const Center(child: CircularProgressIndicator())
                    : const SizedBox(),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildSearchField(BuildContext context) {
    return TextField(
      key: const ValueKey('search'),
      autofocus: true,
      onChanged: (value) {
        context.read<MyClassesCubit>().setSearchString(search: value);
        context.read<MyClassesCubit>().applyFilters();
      },
      style: Theme.of(context).textTheme.bodyLarge,
      decoration: InputDecoration(
        hintText: "Search classes...",
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        filled: false,
        contentPadding: EdgeInsets.zero,
        suffixIcon: IconButton(
          onPressed: () {
            setState(() {
              isSearching = !isSearching;
            });
            context.read<MyClassesCubit>().setSearchString(search: '');
            context.read<MyClassesCubit>().applyFilters();
          },
          icon: const Icon(Icons.close_rounded),
          tooltip: 'Close search',
        ),
      ),
    );
  }
}
