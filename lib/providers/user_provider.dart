import 'package:flutter/material.dart';
import 'package:user_directory/models/user_model.dart';
import 'package:user_directory/services/user_services.dart';

class UserProvider extends ChangeNotifier {
  Users? model;
  String? error;

  Future<void> getUsers() async {
    error = null;
    notifyListeners();
    try {
      model = await UserServices.getData();
    } catch (e) {
      error = "can't load the users, check the internet";
    }
    notifyListeners();
  }
}
