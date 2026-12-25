import 'package:flutter/material.dart';
import 'package:user_directory/models/user_model.dart';

class DetailsScreen extends StatelessWidget {
  final UserModel user;

  const DetailsScreen({required this.user, super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    Widget row(IconData icon, String label, String value) => ListTile(
          leading: Icon(icon, color: scheme.primary),
          title: Text(label, style: TextStyle(color: scheme.outline, fontSize: 13)),
          subtitle: Text(value, style: const TextStyle(fontSize: 16, color: Color(0xFF2B3138))),
        );
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 24),
        children: [
          Center(
            child: CircleAvatar(
              radius: 56,
              backgroundColor: scheme.primaryContainer,
              child: ClipOval(
                child: Image.network(
                  user.image,
                  width: 112,
                  height: 112,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Icon(Icons.person, size: 56, color: scheme.primary),
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(user.name, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: 18),
          Card(
            child: Column(
              children: [
                row(Icons.email_outlined, 'Email', user.email),
                const Divider(height: 1, indent: 16, endIndent: 16),
                row(Icons.location_city_outlined, 'City', user.city),
                const Divider(height: 1, indent: 16, endIndent: 16),
                row(Icons.cake_outlined, 'Age', '${user.age}'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
