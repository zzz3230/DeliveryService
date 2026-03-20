import 'package:test/test.dart';
import 'package:openapi/openapi.dart';


/// tests for UserControllerApi
void main() {
  final instance = Openapi().getUserControllerApi();

  group(UserControllerApi, () {
    //Future<User> getUser() async
    test('test getUser', () async {
      // TODO
    });

    //Future<PersonalUserDto> me() async
    test('test me', () async {
      // TODO
    });

  });
}
