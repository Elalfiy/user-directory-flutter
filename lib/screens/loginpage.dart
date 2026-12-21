import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled1/providers/auth_provider.dart';
import 'package:untitled1/screens/homepage.dart';
import 'package:untitled1/widgets/cutsomtextfiled.dart';

class Loginpage extends StatelessWidget {
  Loginpage({super.key});
  TextEditingController emailcon = TextEditingController();
  TextEditingController passcon = TextEditingController();
  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    var myprovider = Provider.of<AuthProvider>(context, listen: false);
    return Scaffold(
      appBar: AppBar(title: Text("login"), centerTitle: true),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          Icon(Icons.account_circle, size: 150),

          SizedBox(height: 20),

          Form(
            key: formkey,
            child: Column(
              children: [
                Cutsomtextfiled(
                  label: "email",
                  icon: Icons.email,
                  controller: emailcon,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter valid data";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                Cutsomtextfiled(
                  label: "password",
                  icon: Icons.password,
                  controller: passcon,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "please enter valid data";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () async {
                    if (formkey.currentState!.validate()) {
                      await myprovider.logUser(
                        email: emailcon.text,
                        password: passcon.text,
                      );
                    }

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text( myprovider.auth?.message ?? "no response",
                        ),
                        duration: Duration(seconds: 2),
                      ),
                    );
                    if (myprovider.auth?.status == true) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => Homepage()),
                      );
                    }
                  },
                  child: Text("login"),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
