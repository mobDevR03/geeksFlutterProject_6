// ignore_for_file: file_names
import 'ChatPage.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_13_6/ContactlPage.dart';
import 'package:flutter_application_13_6/SettingsPage.dart';
import 'AppDrawer.dart';

class HomePage extends StatefulWidget {
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  const HomePage({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _index = 0;

  late final List<Widget> _pages;

  @override
  void initState() {
    super.initState();
    _pages = [
      const ChatPage(),
      const ContactPage(),
      SettingsPage(
        isDark: widget.isDark,
        onThemeChanged: widget.onThemeChanged,
      ),
    ];
  }

  final List<String> _titles = const ['Viber', 'Contacts', 'Settings'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_titles[_index]), centerTitle: true),

      drawer: AppDrawer(
        currentIndex: _index,
        onSelectTab: (i) => setState(() => _index = i),
        isDark: widget.isDark,
        onThemeChanged: widget.onThemeChanged,
      ),


      body: _pages[_index],

      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.chat), label: 'Chats'),
          NavigationDestination(icon: Icon(Icons.person), label: 'Contacts'),
          NavigationDestination(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    );
  }
}
