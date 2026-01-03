// ignore_for_file: file_names, deprecated_member_use

import 'package:flutter/material.dart';

class AppDrawer extends StatelessWidget {
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;
  final ValueChanged<int> onSelectTab;
  final int currentIndex;

  const AppDrawer({
    super.key,
    required this.onSelectTab,
    required this.isDark,
    required this.onThemeChanged,
    required this.currentIndex
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Colors.purple),
            accountName: const Text('Abdyraev Rinat'),
            accountEmail: const Text('+996 999 333 023'),
            currentAccountPicture: const CircleAvatar(
              child: Icon(Icons.person, size: 40),
            ),
          ),

          _item(
            context,
            icon: Icons.chat,
            title: 'Chats',
            selected: currentIndex == 0,
            onTap: () {
              onSelectTab(0);
              Navigator.pop(context); // закрыть drawer
            },
          ),
          _item(
            context,
            icon: Icons.person,
            title: 'Contacts',
            selected: currentIndex == 1,
            onTap: () {
              onSelectTab(1);
              Navigator.pop(context);
            },
          ),
          _item(
            context,
            icon: Icons.settings,
            title: 'Settings',
            selected: currentIndex == 2,
            onTap: () {
              onSelectTab(2);
              Navigator.pop(context);
            },
          ),

          const Divider(),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: isDark,
              onChanged: onThemeChanged,
              title: const Text('Dark theme'),
              secondary: const Icon(Icons.dark_mode),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _item(
    BuildContext context, {
      required IconData icon,
      required String title,
      required VoidCallback onTap,
      required bool selected,
    }){
    return ListTile(
      leading: Icon(icon), 
      title: Text(title), 
      onTap: onTap,
      selected: selected,
      selectedTileColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
    );
  }

}
