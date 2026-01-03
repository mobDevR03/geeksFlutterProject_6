// ignore_for_file: file_names

import 'package:flutter/material.dart';

class ChatPage extends StatefulWidget {
  const ChatPage({super.key});

  @override
  State<ChatPage> createState() => _ChatPageState();
}

class _ChatPageState extends State<ChatPage> {
  final List<_ChatItem> _chats = [
    _ChatItem(name: 'Aigerim', lastMessage: 'Where are you?', time: '18:42', unread: 2),
    _ChatItem(name: 'Team Flutter', lastMessage: 'Push to GitHub pls', time: '17:10', unread: 0),
    _ChatItem(name: 'Mom', lastMessage: 'Buy bread', time: '15:01', unread: 1),
    _ChatItem(name: 'Asan', lastMessage: 'Ok 👍', time: 'Yesterday', unread: 0),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemCount: _chats.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final c = _chats[index];

        return ListTile(
          leading: CircleAvatar(
            child: Text(c.name.characters.first.toUpperCase()),
          ),
          title: Text(
            c.name,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            c.lastMessage,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          trailing: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(c.time, style: Theme.of(context).textTheme.bodySmall),
              const SizedBox(height: 6),
              if (c.unread > 0)
                Badge(
                  label: Text('${c.unread}'),
                ),
            ],
          ),
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('Open chat with ${c.name}')),
            );
          },
        );
      },
    );
  }
}

class _ChatItem {
  final String name;
  final String lastMessage;
  final String time;
  final int unread;

  const _ChatItem({
    required this.name,
    required this.lastMessage,
    required this.time,
    required this.unread,
  });
}
