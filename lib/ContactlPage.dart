// ignore_for_file: file_names

import 'package:flutter/material.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContactPageState();
}

class _ContactPageState extends State<ContactPage> {
  final _controller = TextEditingController();

  final List<_Contact> _all = const [
    _Contact(name: 'Aigerim', phone: '+996 700 111 222'),
    _Contact(name: 'Asan', phone: '+996 555 333 222'),
    _Contact(name: 'Mom', phone: '+996 999 000 111'),
    _Contact(name: 'Dad', phone: '+996 777 222 111'),
    _Contact(name: 'Team Lead', phone: '+996 500 123 456'),
  ];

  String _q = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = _all
        .where((c) => c.name.toLowerCase().contains(_q.toLowerCase()))
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(12),
          child: TextField(
            controller: _controller,
            decoration: const InputDecoration(
              prefixIcon: Icon(Icons.search),
              hintText: 'Search contacts',
              border: OutlineInputBorder(),
            ),
            onChanged: (v) => setState(() => _q = v),
          ),
        ),
        Expanded(
          child: ListView.separated(
            itemCount: items.length,
            separatorBuilder: (_, _) => const Divider(height: 1),
            itemBuilder: (context, i) {
              final c = items[i];
              return ListTile(
                leading: CircleAvatar(
                  child: Text(c.name.characters.first.toUpperCase()),
                ),
                title: Text(c.name),
                subtitle: Text(c.phone),
                trailing: IconButton(
                  icon: const Icon(Icons.call),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Calling ${c.name}...')),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class _Contact {
  final String name;
  final String phone;

  const _Contact({required this.name, required this.phone});
}
