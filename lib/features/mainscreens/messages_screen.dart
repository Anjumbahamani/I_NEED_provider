import 'package:flutter/material.dart';
import 'package:ineed_provider/theme/app_theme.dart';

class MessagesScreen extends StatelessWidget {
  const MessagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              child: Row(
                children: [
                  const Text('Messages', style: AppTextStyles.title),
                  const Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.more_vert, color: kTextPrimary),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search conversations…',
                  hintStyle: const TextStyle(
                    fontSize: 13,
                    color: kTextSecondary,
                  ),
                  prefixIcon: const Icon(Icons.search, size: 20),
                  fillColor: kCardColor,
                  filled: true,
                  contentPadding: const EdgeInsets.symmetric(
                    vertical: 10,
                    horizontal: 0,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(999),
                    borderSide: const BorderSide(color: kBorderColor),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(999),
                    borderSide: const BorderSide(color: kBorderColor),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                children: const [
                  _MessageTile(
                    name: 'John – Electrician',
                    lastMessage: 'I can arrive between 2 and 4 PM…',
                    time: '10:45 AM',
                    unread: true,
                  ),
                  _MessageTile(
                    name: 'Sarah – Plumbing',
                    lastMessage: 'Sure, I will bring the tools.',
                    time: '09:18 AM',
                  ),
                  _MessageTile(
                    name: 'Mike – House Cleaning',
                    lastMessage: 'Thanks for your help with the kitchen…',
                    time: 'Yesterday',
                  ),
                  _MessageTile(
                    name: 'Customer Support',
                    lastMessage: 'Your ticket #1243 has been…',
                    time: 'Oct 28',
                  ),
                  _MessageTile(
                    name: 'Elena – Landscaping',
                    lastMessage: 'The replacement plants are ready.',
                    time: 'Oct 24',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MessageTile extends StatelessWidget {
  final String name;
  final String lastMessage;
  final String time;
  final bool unread;

  const _MessageTile({
    required this.name,
    required this.lastMessage,
    required this.time,
    this.unread = false,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        radius: 22,
        backgroundColor: const Color(0xFFE5F0FF),
        child: Text(
          name.isNotEmpty ? name[0] : '?',
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: kPrimaryColor,
          ),
        ),
      ),
      title: Text(
        name,
        style: TextStyle(
          fontSize: 14,
          fontWeight: unread ? FontWeight.w700 : FontWeight.w600,
          color: kTextPrimary,
        ),
      ),
      subtitle: Text(
        lastMessage,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 12, color: kTextSecondary),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            time,
            style: const TextStyle(fontSize: 11, color: kTextSecondary),
          ),
          const SizedBox(height: 4),
          if (unread)
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: kPrimaryColor,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
      onTap: () {},
    );
  }
}
