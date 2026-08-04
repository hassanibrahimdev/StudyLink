import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../router/router_names.dart';

class StudyLinkAppBar extends StatelessWidget implements PreferredSizeWidget {
  const StudyLinkAppBar({super.key, required this.title, this.actions});

  final Widget title;
  final List<Widget>? actions;

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 700;

    return AppBar(
      title: title,
      actions: [

        if (!isMobile)
          TextButton(
            onPressed: () => context.go(RouterNames.viewClass),
            child: const Text("Classes"),
          ),
        if (!isMobile)
          TextButton(
            onPressed: () => context.go(RouterNames.viewAnnouncements),
            child: const Text("Announcements"),
          ),
        if (!isMobile)
          TextButton(
            onPressed: () => context.go(RouterNames.viewChats),
            child: const Text("Chats"),
          ),
        if (!isMobile)
          TextButton(
            onPressed: () => context.go(RouterNames.viewFiles),
            child: const Text("Files"),
          ),
        const SizedBox(width: 40,),
        ...?actions,
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
