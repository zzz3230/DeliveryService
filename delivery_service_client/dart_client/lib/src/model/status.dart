//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_collection/built_collection.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'status.g.dart';

class Status extends EnumClass {

  @BuiltValueEnumConst(wireName: r'WAITING_PICKUP')
  static const Status WAITING_PICKUP = _$WAITING_PICKUP;
  @BuiltValueEnumConst(wireName: r'PICKED_UP')
  static const Status PICKED_UP = _$PICKED_UP;
  @BuiltValueEnumConst(wireName: r'INBOUND_TO_WAREHOUSE')
  static const Status INBOUND_TO_WAREHOUSE = _$INBOUND_TO_WAREHOUSE;
  @BuiltValueEnumConst(wireName: r'AT_WAREHOUSE')
  static const Status AT_WAREHOUSE = _$AT_WAREHOUSE;
  @BuiltValueEnumConst(wireName: r'OUT_FOR_DELIVERY')
  static const Status OUT_FOR_DELIVERY = _$OUT_FOR_DELIVERY;
  @BuiltValueEnumConst(wireName: r'COURIER_DELIVERY')
  static const Status COURIER_DELIVERY = _$COURIER_DELIVERY;
  @BuiltValueEnumConst(wireName: r'DELIVERED')
  static const Status DELIVERED = _$DELIVERED;

  static Serializer<Status> get serializer => _$statusSerializer;

  const Status._(String name): super(name);

  static BuiltSet<Status> get values => _$values;
  static Status valueOf(String name) => _$valueOf(name);
}

/// Optionally, enum_class can generate a mixin to go with your enum for use
/// with Angular. It exposes your enum constants as getters. So, if you mix it
/// in to your Dart component class, the values become available to the
/// corresponding Angular template.
///
/// Trigger mixin generation by writing a line like this one next to your enum.
abstract class StatusMixin = Object with _$StatusMixin;

