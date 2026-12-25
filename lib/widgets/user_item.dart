import 'package:flutter/material.dart';
import 'package:user_directory/models/user_model.dart';
import 'package:user_directory/screens/details_screen.dart';

class UserItem extends StatelessWidget {
  final UserModel user;

  const UserItem({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
        leading: CircleAvatar(
          radius: 24,
          backgroundColor: scheme.primaryContainer,
          child: ClipOval(
            child: Image.network(
              user.image,
              width: 48,
              height: 48,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Icon(Icons.person, color: scheme.primary),
            ),
          ),
        ),
        title: Text(user.name, style: const TextStyle(fontWeight: FontWeight.w600)),
        subtitle: Text(user.email),
        trailing: Icon(Icons.chevron_right, color: scheme.outline),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => DetailsScreen(user: user)));
        },
      ),
    );
  }
}
