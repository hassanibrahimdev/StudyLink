import 'package:flutter/material.dart';
import 'package:study_link/core/layout/app_dialog.dart';
import 'package:study_link/features/class/domain/entities/content_category.dart';
import 'package:study_link/features/class/domain/entities/student.dart';

class ClassCreateCategoryCard extends StatelessWidget {
  const ClassCreateCategoryCard({
    super.key,
    required this.id,
    required this.student,
    required this.create,
    required this.getContentCategory,
  });

  final String id;
  final Student? student;
  final Function({
    required String classId,
    required String name,
    required String? description,
  })
  create;
  final VoidCallback getContentCategory;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          rootDialog(
            context: context,
            child: CreateCategoryDialog(
              id: id,
              student: student,
              create: create,
              getContentCategory: getContentCategory,
            ),
          );
        },
        child: Center(child: Icon(Icons.add, size: 40)),
      ),
    );
  }
}

class ClassCategoryCard extends StatelessWidget {
  const ClassCategoryCard({super.key, required this.category});

  final ContentCategory category;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 0,
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          // TODO: Open category
        },
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () {
              // Select category
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                children: [
                  (category.name == "Chat")
                      ? Icon(Icons.chat_bubble_outline_rounded)
                      : (category.name == "Announcements")
                      ? Icon(Icons.campaign_outlined)
                      : (category.name == "Resources")
                      ? Icon(Icons.folder_outlined)
                      : Icon(Icons.category_outlined),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      category.name,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
