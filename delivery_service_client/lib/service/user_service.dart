import 'package:openapi/openapi.dart';

abstract class UserService {
  Future<String> getQrcode();
  Future<PersonalUserDto> getMyUserdata();

}