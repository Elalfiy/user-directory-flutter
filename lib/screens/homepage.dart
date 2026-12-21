import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled1/providers/user_provider.dart';
import 'package:untitled1/widgets/user_item.dart';

class Homepage extends StatelessWidget {
  const Homepage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Users', style: TextStyle(color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),

      body: Consumer<UserProvider>(builder: (context,value,child){

        final listuser=value.model?.users;

        if(value.error!=null){

          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(value.error!),
                TextButton(onPressed: ()=>value.getUsers(), child: Text("try again")),
              ],
            ),
          );
        }

        if(listuser==null){

          return Center(child:CircularProgressIndicator(),);
        }
        else{

          return ListView.builder(
            itemCount: listuser.length,
            itemBuilder: (context, index) => UserItem(user: listuser[index]),
          );
        }
       
      }),
    );
  }
}
