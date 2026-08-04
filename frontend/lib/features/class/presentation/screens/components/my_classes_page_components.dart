import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:study_link/features/class/presentation/cubit/my_classes_cubit.dart';

import '../../../../../core/layout/app_dialog.dart';

class ClassCard extends StatelessWidget {
  const ClassCard({
    super.key,
    this.myClass,
    required this.onTap,
    required this.onAbout,
    required this.onLeave,
  });

  final dynamic myClass;
  final VoidCallback onTap;
  final VoidCallback onAbout;
  final VoidCallback onLeave;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // Generate a consistent color from the class name
    final colors = [
      colorScheme.primary,
      colorScheme.secondary,
      colorScheme.tertiary,
      colorScheme.error,
    ];
    final avatarColor = colors[myClass.name.hashCode.abs() % colors.length];

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: colorScheme.outlineVariant.withValues(alpha: 0.5),
          width: 1,
        ),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              // Avatar
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [avatarColor, avatarColor.withValues(alpha: 0.7)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: Text(
                  myClass.name[0].toUpperCase(),
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 14),

              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            myClass.name,
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: myClass.isPrivate
                                ? colorScheme.primaryContainer.withValues(
                                    alpha: 0.5,
                                  )
                                : colorScheme.secondaryContainer.withValues(
                                    alpha: 0.5,
                                  ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                myClass.isPrivate
                                    ? Icons.lock_rounded
                                    : Icons.public_rounded,
                                size: 12,
                                color: myClass.isPrivate
                                    ? colorScheme.primary
                                    : colorScheme.secondary,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                myClass.isPrivate ? "Private" : "Public",
                                style: theme.textTheme.bodySmall?.copyWith(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w500,
                                  color: myClass.isPrivate
                                      ? colorScheme.primary
                                      : colorScheme.secondary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      myClass.description ?? "No description",
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),

              // More button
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
                      onLeave();
                      break;
                    case "about":
                      onAbout();
                      break;
                  }
                },
                itemBuilder: (context) => [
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
                        Text(
                          "Leave",
                          style: TextStyle(color: colorScheme.error),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ClassEmptyState extends StatelessWidget {
  const ClassEmptyState({super.key, required this.createClass});

  final VoidCallback createClass;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.class_outlined, size: 64, color: colorScheme.primary),
              const SizedBox(height: 20),

              Text(
                "No classes yet",
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 8),

              Text(
                "Create your first class or join one using a class code.",
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 28),

              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () => createClass(),
                  icon: const Icon(Icons.add),
                  label: const Text("Create Class"),
                ),
              ),

              const SizedBox(height: 8),

              TextButton(
                onPressed: () => rootDialog(
                  context: context,
                  child: JoinClassDialog(
                    joinClass: ({required code}) =>
                        context.read<MyClassesCubit>().joinClass(code: code),
                  ),
                ),
                child: const Text("Join with code"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
