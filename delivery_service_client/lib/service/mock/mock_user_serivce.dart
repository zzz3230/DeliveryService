import 'package:delivery_service_client/service/user_service.dart';
import 'package:openapi/openapi.dart';

class MockUserService extends UserService {
  Future<String> getQrcode() async {
    await Future.delayed(Duration(seconds: 2));
    return "12345*6";
  }

  Future<String> getTest() async {
    await Future.delayed(Duration(seconds: 3));

    return "Hello!";
  }

  @override
  Future<PersonalUserDto> getMyUserdata() {
    return Future.value(PersonalUserDto((dto) {
      dto.id = 10;
      dto.username = "tset_user";
      dto.role = Role.ADMIN;
      dto.personalCode = "SOME_PersonalCode000";
    }));
  }
}
