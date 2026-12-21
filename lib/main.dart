import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled1/providers/auth_provider.dart';
import 'package:untitled1/providers/user_provider.dart';
import 'package:untitled1/screens/homepage.dart';
import 'package:untitled1/screens/loginpage.dart';

void main() {
  runApp( MultiProvider(providers: [

    ChangeNotifierProvider(create: (context)=>AuthProvider(),),
    ChangeNotifierProvider(create: (context)=>UserProvider(),)
    
  ],child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home:  Homepage(),
      
    );
  }
}
