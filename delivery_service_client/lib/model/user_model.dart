

import 'package:delivery_service_client/service/user_service.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class UserModel extends ChangeNotifier {

  Future<PersonalUserDto>? _meFuture;
  final UserService service;

  UserModel(this.service);

  Future<PersonalUserDto> _fetchMe() {
    _meFuture ??= service.getMyUserdata();
    return _meFuture!;
  }

  Future<String> getUsername() async {
    return (await _fetchMe()).username!;
  }

  Future<void> refresh() async {
    _meFuture = service.getMyUserdata();
    notifyListeners();
  }
}