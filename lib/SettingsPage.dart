// ignore_for_file: file_names, deprecated_member_use

import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  final bool isDark;
  final ValueChanged<bool> onThemeChanged;

  const SettingsPage({
    super.key,
    required this.isDark,
    required this.onThemeChanged,
  });

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notifications = true;
  double _textScale = 1.0;

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SwitchListTile(
          value: _notifications,
          onChanged: (v) => setState(() => _notifications = v),
          title: const Text('Notifications'),
          secondary: const Icon(Icons.notifications),
        ),
        ListTile(
          leading: const Icon(Icons.text_fields),
          title: const Text('Text size'),
          subtitle: Slider(
            value: _textScale,
            min: 0.9,
            max: 1.3,
            divisions: 4,
            label: _textScale.toStringAsFixed(1),
            onChanged: (v) => setState(() => _textScale = v),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text('Preview text with current size',  textScaleFactor: _textScale),
        ),
      ],
    );
  }
}
