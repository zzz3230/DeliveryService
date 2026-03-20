//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:openapi/src/model/status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'shipment_dto.g.dart';

/// ShipmentDto
///
/// Properties:
/// * [trackingNumber] 
/// * [senderUserId] 
/// * [recipientUserId] 
/// * [currentStatus] 
/// * [warehouseId] 
@BuiltValue()
abstract class ShipmentDto implements Built<ShipmentDto, ShipmentDtoBuilder> {
  @BuiltValueField(wireName: r'trackingNumber')
  String? get trackingNumber;

  @BuiltValueField(wireName: r'senderUserId')
  int? get senderUserId;

  @BuiltValueField(wireName: r'recipientUserId')
  int? get recipientUserId;

  @BuiltValueField(wireName: r'currentStatus')
  Status? get currentStatus;
  // enum currentStatusEnum {  WAITING_PICKUP,  PICKED_UP,  INBOUND_TO_WAREHOUSE,  AT_WAREHOUSE,  OUT_FOR_DELIVERY,  COURIER_DELIVERY,  DELIVERED,  };

  @BuiltValueField(wireName: r'warehouseId')
  int? get warehouseId;

  ShipmentDto._();

  factory ShipmentDto([void updates(ShipmentDtoBuilder b)]) = _$ShipmentDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ShipmentDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ShipmentDto> get serializer => _$ShipmentDtoSerializer();
}

class _$ShipmentDtoSerializer implements PrimitiveSerializer<ShipmentDto> {
  @override
  final Iterable<Type> types = const [ShipmentDto, _$ShipmentDto];

  @override
  final String wireName = r'ShipmentDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ShipmentDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.trackingNumber != null) {
      yield r'trackingNumber';
      yield serializers.serialize(
        object.trackingNumber,
        specifiedType: const FullType(String),
      );
    }
    if (object.senderUserId != null) {
      yield r'senderUserId';
      yield serializers.serialize(
        object.senderUserId,
        specifiedType: const FullType(int),
      );
    }
    if (object.recipientUserId != null) {
      yield r'recipientUserId';
      yield serializers.serialize(
        object.recipientUserId,
        specifiedType: const FullType(int),
      );
    }
    if (object.currentStatus != null) {
      yield r'currentStatus';
      yield serializers.serialize(
        object.currentStatus,
        specifiedType: const FullType(Status),
      );
    }
    if (object.warehouseId != null) {
      yield r'warehouseId';
      yield serializers.serialize(
        object.warehouseId,
        specifiedType: const FullType(int),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    ShipmentDto object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ShipmentDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'trackingNumber':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.trackingNumber = valueDes;
          break;
        case r'senderUserId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.senderUserId = valueDes;
          break;
        case r'recipientUserId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.recipientUserId = valueDes;
          break;
        case r'currentStatus':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Status),
          ) as Status;
          result.currentStatus = valueDes;
          break;
        case r'warehouseId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.warehouseId = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  ShipmentDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ShipmentDtoBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}

