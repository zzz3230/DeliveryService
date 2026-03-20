// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'role.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const Role _$CLIENT = const Role._('CLIENT');
const Role _$COURIER = const Role._('COURIER');
const Role _$OPERATOR = const Role._('OPERATOR');
const Role _$MANAGER = const Role._('MANAGER');
const Role _$SUPERVISOR = const Role._('SUPERVISOR');
const Role _$ADMIN = const Role._('ADMIN');

Role _$valueOf(String name) {
  switch (name) {
    case 'CLIENT':
      return _$CLIENT;
    case 'COURIER':
      return _$COURIER;
    case 'OPERATOR':
      return _$OPERATOR;
    case 'MANAGER':
      return _$MANAGER;
    case 'SUPERVISOR':
      return _$SUPERVISOR;
    case 'ADMIN':
      return _$ADMIN;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<Role> _$values = BuiltSet<Role>(const <Role>[
  _$CLIENT,
  _$COURIER,
  _$OPERATOR,
  _$MANAGER,
  _$SUPERVISOR,
  _$ADMIN,
]);

class _$RoleMeta {
  const _$RoleMeta();
  Role get CLIENT => _$CLIENT;
  Role get COURIER => _$COURIER;
  Role get OPERATOR => _$OPERATOR;
  Role get MANAGER => _$MANAGER;
  Role get SUPERVISOR => _$SUPERVISOR;
  Role get ADMIN => _$ADMIN;
  Role valueOf(String name) => _$valueOf(name);
  BuiltSet<Role> get values => _$values;
}

abstract class _$RoleMixin {
  // ignore: non_constant_identifier_names
  _$RoleMeta get Role => const _$RoleMeta();
}

Serializer<Role> _$roleSerializer = _$RoleSerializer();

class _$RoleSerializer implements PrimitiveSerializer<Role> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'CLIENT': 'CLIENT',
    'COURIER': 'COURIER',
    'OPERATOR': 'OPERATOR',
    'MANAGER': 'MANAGER',
    'SUPERVISOR': 'SUPERVISOR',
    'ADMIN': 'ADMIN',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'CLIENT': 'CLIENT',
    'COURIER': 'COURIER',
    'OPERATOR': 'OPERATOR',
    'MANAGER': 'MANAGER',
    'SUPERVISOR': 'SUPERVISOR',
    'ADMIN': 'ADMIN',
  };

  @override
  final Iterable<Type> types = const <Type>[Role];
  @override
  final String wireName = 'Role';

  @override
  Object serialize(Serializers serializers, Role object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  Role deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      Role.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
