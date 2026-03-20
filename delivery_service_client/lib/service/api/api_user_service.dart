
import 'package:delivery_service_client/service/user_service.dart';
import 'package:dio/dio.dart';
import 'package:openapi/openapi.dart';

class ApiUserService extends UserService {
  @override
  Future<PersonalUserDto> getMyUserdata() async {
    final dio = Dio();
    dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) {
          options.headers["Authorization"] = "Bearer TOKEN";
          return handler.next(options);
        },
      ),
    );

    final api = Openapi(dio: dio);

    var user = await api.getUserControllerApi().me();

    return user.data!;
  }

  @override
  Future<String> getQrcode() {
    // TODO: implement getQrcode
    throw UnimplementedError();
  }

}