import 'package:flutter_test/flutter_test.dart';
import 'package:user_directory/models/user_model.dart';

void main() {
  test('read users from randomuser json', () {
    final u = Users.fromJson(json: {
      'results': [
        {
          'name': {'first': 'Blake', 'last': 'Brar'},
          'email': 'b@example.com',
          'location': {'city': 'Sidney'},
          'dob': {'age': 34},
          'picture': {'large': 'p.jpg'}
        }
      ]
    });
    expect(u.users.first.name, 'Blake Brar');
    expect(u.users.first.age, 34);
  });
}
