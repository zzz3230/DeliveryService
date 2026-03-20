// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'status.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const Status _$WAITING_PICKUP = const Status._('WAITING_PICKUP');
const Status _$PICKED_UP = const Status._('PICKED_UP');
const Status _$INBOUND_TO_WAREHOUSE = const Status._('INBOUND_TO_WAREHOUSE');
const Status _$AT_WAREHOUSE = const Status._('AT_WAREHOUSE');
const Status _$OUT_FOR_DELIVERY = const Status._('OUT_FOR_DELIVERY');
const Status _$COURIER_DELIVERY = const Status._('COURIER_DELIVERY');
const Status _$DELIVERED = const Status._('DELIVERED');

Status _$valueOf(String name) {
  switch (name) {
    case 'WAITING_PICKUP':
      return _$WAITING_PICKUP;
    case 'PICKED_UP':
      return _$PICKED_UP;
    case 'INBOUND_TO_WAREHOUSE':
      return _$INBOUND_TO_WAREHOUSE;
    case 'AT_WAREHOUSE':
      return _$AT_WAREHOUSE;
    case 'OUT_FOR_DELIVERY':
      return _$OUT_FOR_DELIVERY;
    case 'COURIER_DELIVERY':
      return _$COURIER_DELIVERY;
    case 'DELIVERED':
      return _$DELIVERED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<Status> _$values = BuiltSet<Status>(const <Status>[
  _$WAITING_PICKUP,
  _$PICKED_UP,
  _$INBOUND_TO_WAREHOUSE,
  _$AT_WAREHOUSE,
  _$OUT_FOR_DELIVERY,
  _$COURIER_DELIVERY,
  _$DELIVERED,
]);

class _$StatusMeta {
  const _$StatusMeta();
  Status get WAITING_PICKUP => _$WAITING_PICKUP;
  Status get PICKED_UP => _$PICKED_UP;
  Status get INBOUND_TO_WAREHOUSE => _$INBOUND_TO_WAREHOUSE;
  Status get AT_WAREHOUSE => _$AT_WAREHOUSE;
  Status get OUT_FOR_DELIVERY => _$OUT_FOR_DELIVERY;
  Status get COURIER_DELIVERY => _$COURIER_DELIVERY;
  Status get DELIVERED => _$DELIVERED;
  Status valueOf(String name) => _$valueOf(name);
  BuiltSet<Status> get values => _$values;
}

abstract class _$StatusMixin {
  // ignore: non_constant_identifier_names
  _$StatusMeta get Status => const _$StatusMeta();
}

Serializer<Status> _$statusSerializer = _$StatusSerializer();

class _$StatusSerializer implements PrimitiveSerializer<Status> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'WAITING_PICKUP': 'WAITING_PICKUP',
    'PICKED_UP': 'PICKED_UP',
    'INBOUND_TO_WAREHOUSE': 'INBOUND_TO_WAREHOUSE',
    'AT_WAREHOUSE': 'AT_WAREHOUSE',
    'OUT_FOR_DELIVERY': 'OUT_FOR_DELIVERY',
    'COURIER_DELIVERY': 'COURIER_DELIVERY',
    'DELIVERED': 'DELIVERED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'WAITING_PICKUP': 'WAITING_PICKUP',
    'PICKED_UP': 'PICKED_UP',
    'INBOUND_TO_WAREHOUSE': 'INBOUND_TO_WAREHOUSE',
    'AT_WAREHOUSE': 'AT_WAREHOUSE',
    'OUT_FOR_DELIVERY': 'OUT_FOR_DELIVERY',
    'COURIER_DELIVERY': 'COURIER_DELIVERY',
    'DELIVERED': 'DELIVERED',
  };

  @override
  final Iterable<Type> types = const <Type>[Status];
  @override
  final String wireName = 'Status';

  @override
  Object serialize(Serializers serializers, Status object,
          {FullType specifiedType = FullType.unspecified}) =>
      _toWire[object.name] ?? object.name;

  @override
  Status deserialize(Serializers serializers, Object serialized,
          {FullType specifiedType = FullType.unspecified}) =>
      Status.valueOf(
          _fromWire[serialized] ?? (serialized is String ? serialized : ''));
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
