import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:user_directory/providers/user_provider.dart';
import 'package:user_directory/widgets/user_item.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('Users')),
      body: Consumer<UserProvider>(builder: (context, value, child) {
        final listuser = value.model?.users;

        if (value.error != null) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.wifi_off, size: 48, color: scheme.outline),
                const SizedBox(height: 8),
                Text(value.error!, textAlign: TextAlign.center),
                const SizedBox(height: 8),
                FilledButton.tonal(onPressed: () => value.getUsers(), child: const Text("Try again")),
              ],
            ),
          );
        }

        if (listuser == null) {
          return const Center(child: CircularProgressIndicator());
        }
        return RefreshIndicator(
          onRefresh: () async => value.getUsers(),
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(vertical: 10),
            itemCount: listuser.length,
            itemBuilder: (context, index) => UserItem(user: listuser[index]),
          ),
        );
      }),
    );
  }
}
