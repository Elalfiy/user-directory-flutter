import 'package:flutter/material.dart';
import 'package:untitled1/models/user_model.dart';

class DetailsScreen extends StatelessWidget {
  final UserModel user;

  const DetailsScreen({required this.user, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(user.name),
      ),
      body: Column(
        
        mainAxisAlignment: MainAxisAlignment.start,
        children: [

          Image.network(
            user.image,
            errorBuilder: (context, error, stackTrace) => Icon(Icons.image_not_supported),
          ),

           SizedBox(height: 10),

          Text("Name: ${user.name}"),
          Text("Email: ${user.email}"),
          Text("City: ${user.city}"),
          Text("Age: ${user.age}"),
        ],
      ),
    );
  }
}
