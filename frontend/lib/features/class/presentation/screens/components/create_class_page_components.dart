import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/create_class_cubit.dart';
import '../../cubit/create_class_state.dart';

class CreateClassAppBarTitle extends StatelessWidget {
  const CreateClassAppBarTitle({super.key, required this.theme});

  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Text(
      "Create Class",
      style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
    );
  }
}

class CreateClassHeaderSection extends StatelessWidget {
  const CreateClassHeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            colorScheme.primaryContainer.withValues(alpha: 0.4),
            colorScheme.secondaryContainer.withValues(alpha: 0.2),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(Icons.school_rounded, size: 48, color: colorScheme.primary),
          const SizedBox(height: 12),
          Text(
            "Set up your new class",
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "Fill in the details below to create a class and start collaborating.",
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}

class CreateClassForm extends StatefulWidget {
  const CreateClassForm({super.key});

  @override
  State<CreateClassForm> createState() => _CreateClassFormState();
}

class _CreateClassFormState extends State<CreateClassForm> {
  bool isPrivate = true;
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  Future<void> _createClass() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    await context.read<CreateClassCubit>().createClass(
      name: _nameController.text.trim(),
      description: _descriptionController.text.trim(),
      isPrivate: isPrivate,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header: Class Details
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  Icons.class_rounded,
                  size: 20,
                  color: colorScheme.onPrimaryContainer,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                "Class Details",
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Class Name field
          Text(
            "Class Name",
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return "Required";
              }
              return null;
            },
            keyboardType: TextInputType.name,
            decoration: InputDecoration(
              hintText: "Enter class name",
              hintStyle: TextStyle(color: theme.hintColor),
              prefixIcon: const Icon(Icons.edit_outlined),
            ),
            controller: _nameController,
            textCapitalization: TextCapitalization.words,
          ),
          const SizedBox(height: 20),

          // Class Description field
          Text(
            "Class Description",
            style: theme.textTheme.bodyMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            "Optional — help members understand what this class is about.",
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          TextFormField(
            keyboardType: TextInputType.multiline,
            maxLines: 3,
            minLines: 2,
            decoration: InputDecoration(
              hintText: "Enter class description",
              hintStyle: TextStyle(color: theme.hintColor),
              prefixIcon: const Padding(
                padding: EdgeInsets.only(bottom: 32),
                child: Icon(Icons.description_outlined),
              ),
              alignLabelWithHint: true,
            ),
            controller: _descriptionController,
          ),
          const SizedBox(height: 24),

          // Privacy toggle card
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),

            child: Material(
              color: isPrivate
                  ? colorScheme.primaryContainer.withValues(alpha: 0.3)
                  : colorScheme.secondaryContainer.withValues(alpha: 0.3),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(
                  color: isPrivate
                      ? colorScheme.primaryContainer
                      : colorScheme.secondaryContainer,
                  width: 1.5,
                ),
              ),
              child: SwitchListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                secondary: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  transitionBuilder: (child, animation) =>
                      ScaleTransition(scale: animation, child: child),
                  child: Icon(
                    isPrivate ? Icons.lock_rounded : Icons.public_rounded,
                    key: ValueKey(isPrivate),
                    color: isPrivate
                        ? colorScheme.primary
                        : colorScheme.secondary,
                  ),
                ),
                title: Text(
                  isPrivate ? 'Private Class' : 'Public Class',
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  child: Text(
                    isPrivate
                        ? 'Users must request to join.'
                        : 'Anyone with the join code can join.',
                    key: ValueKey(isPrivate),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
                value: isPrivate,
                onChanged: (value) {
                  setState(() {
                    isPrivate = value;
                  });
                },
              ),
            ),
          ),
          const SizedBox(height: 32),

          // Create button
          BlocBuilder<CreateClassCubit, CreateClassState>(
            builder: (BuildContext context, CreateClassState state) {
              return SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: (state.isLoading)
                      ? null
                      : () {
                          _createClass();
                        },
                  icon: state.isLoading
                      ? SizedBox(
                          width: 20,
                          height: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colorScheme.onPrimary,
                          ),
                        )
                      : const Icon(Icons.add_rounded),
                  label: Text(
                    state.isLoading ? "Creating..." : "Create Class",
                    style: const TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 16,
                    ),
                  ),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
