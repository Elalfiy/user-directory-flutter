import 'package:flutter/material.dart';
import 'package:untitled1/models/user_model.dart';
import 'package:untitled1/screens/details_screen.dart';

class UserItem extends StatelessWidget {
  final UserModel user;

  const UserItem({super.key, required this.user});

  @override
  Widget build(BuildContext context) {

     return ListTile(

        leading: Image.network(user.image,errorBuilder: (context, error, stackTrace) => Icon(Icons.broken_image),),

        title: Text(user.name),
        subtitle: Text(user.email),

        onTap: (){

          Navigator.push(context, MaterialPageRoute(builder:(context)=>DetailsScreen(user:user)));
        },
     );
  }
}
