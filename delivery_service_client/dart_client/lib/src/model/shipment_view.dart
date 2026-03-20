//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:openapi/src/model/status.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'shipment_view.g.dart';

/// ShipmentView
///
/// Properties:
/// * [trackingNumber] 
/// * [senderUserId] 
/// * [senderUsername] 
/// * [recipientUserId] 
/// * [recipientUsername] 
/// * [currentStatus] 
/// * [warehouseId] 
@BuiltValue()
abstract class ShipmentView implements Built<ShipmentView, ShipmentViewBuilder> {
  @BuiltValueField(wireName: r'trackingNumber')
  String? get trackingNumber;

  @BuiltValueField(wireName: r'senderUserId')
  int? get senderUserId;

  @BuiltValueField(wireName: r'senderUsername')
  String? get senderUsername;

  @BuiltValueField(wireName: r'recipientUserId')
  int? get recipientUserId;

  @BuiltValueField(wireName: r'recipientUsername')
  String? get recipientUsername;

  @BuiltValueField(wireName: r'currentStatus')
  Status? get currentStatus;
  // enum currentStatusEnum {  WAITING_PICKUP,  PICKED_UP,  INBOUND_TO_WAREHOUSE,  AT_WAREHOUSE,  OUT_FOR_DELIVERY,  COURIER_DELIVERY,  DELIVERED,  };

  @BuiltValueField(wireName: r'warehouseId')
  int? get warehouseId;

  ShipmentView._();

  factory ShipmentView([void updates(ShipmentViewBuilder b)]) = _$ShipmentView;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ShipmentViewBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ShipmentView> get serializer => _$ShipmentViewSerializer();
}

class _$ShipmentViewSerializer implements PrimitiveSerializer<ShipmentView> {
  @override
  final Iterable<Type> types = const [ShipmentView, _$ShipmentView];

  @override
  final String wireName = r'ShipmentView';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ShipmentView object, {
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
    if (object.senderUsername != null) {
      yield r'senderUsername';
      yield serializers.serialize(
        object.senderUsername,
        specifiedType: const FullType(String),
      );
    }
    if (object.recipientUserId != null) {
      yield r'recipientUserId';
      yield serializers.serialize(
        object.recipientUserId,
        specifiedType: const FullType(int),
      );
    }
    if (object.recipientUsername != null) {
      yield r'recipientUsername';
      yield serializers.serialize(
        object.recipientUsername,
        specifiedType: const FullType(String),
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
    ShipmentView object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required ShipmentViewBuilder result,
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
        case r'senderUsername':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.senderUsername = valueDes;
          break;
        case r'recipientUserId':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.recipientUserId = valueDes;
          break;
        case r'recipientUsername':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.recipientUsername = valueDes;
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
  ShipmentView deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ShipmentViewBuilder();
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

