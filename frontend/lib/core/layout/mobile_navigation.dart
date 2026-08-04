import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:study_link/router/router_names.dart';

int index = 1;
List<String> pageNames = [
  RouterNames.viewAnnouncements,
  RouterNames.viewClass,
  RouterNames.viewChats,
  RouterNames.viewFiles,
];

class MobileNavigation extends StatefulWidget {
  const MobileNavigation({super.key});

  @override
  State<MobileNavigation> createState() => _MobileNavigationState();
}

class _MobileNavigationState extends State<MobileNavigation> {
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      elevation: 8,
      currentIndex: index,
      selectedItemColor: Theme.of(context).colorScheme.primary,
      unselectedItemColor: Colors.grey,
      showUnselectedLabels: true,

      onTap: (value) {
        if (index == value) return;

        setState(() {
          index = value;
        });

        context.go(pageNames[value]);
      },

      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.campaign_outlined),
          activeIcon: Icon(Icons.campaign),
          label: 'Announcements',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.groups_outlined),
          activeIcon: Icon(Icons.groups),
          label: 'Classes',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.chat_bubble_outline),
          activeIcon: Icon(Icons.chat_bubble),
          label: 'Chats',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.folder_open_outlined),
          activeIcon: Icon(Icons.folder_open),
          label: 'Files',
        ),
      ],
    );
  }
}
