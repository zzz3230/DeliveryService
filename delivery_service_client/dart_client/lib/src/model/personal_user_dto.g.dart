// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'personal_user_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PersonalUserDto extends PersonalUserDto {
  @override
  final int? id;
  @override
  final String? username;
  @override
  final Role? role;
  @override
  final String? personalCode;

  factory _$PersonalUserDto([void Function(PersonalUserDtoBuilder)? updates]) =>
      (PersonalUserDtoBuilder()..update(updates))._build();

  _$PersonalUserDto._({this.id, this.username, this.role, this.personalCode})
      : super._();
  @override
  PersonalUserDto rebuild(void Function(PersonalUserDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PersonalUserDtoBuilder toBuilder() => PersonalUserDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PersonalUserDto &&
        id == other.id &&
        username == other.username &&
        role == other.role &&
        personalCode == other.personalCode;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, username.hashCode);
    _$hash = $jc(_$hash, role.hashCode);
    _$hash = $jc(_$hash, personalCode.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PersonalUserDto')
          ..add('id', id)
          ..add('username', username)
          ..add('role', role)
          ..add('personalCode', personalCode))
        .toString();
  }
}

class PersonalUserDtoBuilder
    implements Builder<PersonalUserDto, PersonalUserDtoBuilder> {
  _$PersonalUserDto? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _username;
  String? get username => _$this._username;
  set username(String? username) => _$this._username = username;

  Role? _role;
  Role? get role => _$this._role;
  set role(Role? role) => _$this._role = role;

  String? _personalCode;
  String? get personalCode => _$this._personalCode;
  set personalCode(String? personalCode) => _$this._personalCode = personalCode;

  PersonalUserDtoBuilder() {
    PersonalUserDto._defaults(this);
  }

  PersonalUserDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _username = $v.username;
      _role = $v.role;
      _personalCode = $v.personalCode;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PersonalUserDto other) {
    _$v = other as _$PersonalUserDto;
  }

  @override
  void update(void Function(PersonalUserDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PersonalUserDto build() => _build();

  _$PersonalUserDto _build() {
    final _$result = _$v ??
        _$PersonalUserDto._(
          id: id,
          username: username,
          role: role,
          personalCode: personalCode,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
