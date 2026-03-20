//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'create_shipment_request.g.dart';

/// CreateShipmentRequest
///
/// Properties:
/// * [weight] 
/// * [volume] 
/// * [recipientUsername] 
/// * [warehouseId] 
@BuiltValue()
abstract class CreateShipmentRequest implements Built<CreateShipmentRequest, CreateShipmentRequestBuilder> {
  @BuiltValueField(wireName: r'weight')
  double? get weight;

  @BuiltValueField(wireName: r'volume')
  double? get volume;

  @BuiltValueField(wireName: r'recipientUsername')
  String? get recipientUsername;

  @BuiltValueField(wireName: r'warehouseId')
  int? get warehouseId;

  CreateShipmentRequest._();

  factory CreateShipmentRequest([void updates(CreateShipmentRequestBuilder b)]) = _$CreateShipmentRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CreateShipmentRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CreateShipmentRequest> get serializer => _$CreateShipmentRequestSerializer();
}

class _$CreateShipmentRequestSerializer implements PrimitiveSerializer<CreateShipmentRequest> {
  @override
  final Iterable<Type> types = const [CreateShipmentRequest, _$CreateShipmentRequest];

  @override
  final String wireName = r'CreateShipmentRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CreateShipmentRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.weight != null) {
      yield r'weight';
      yield serializers.serialize(
        object.weight,
        specifiedType: const FullType(double),
      );
    }
    if (object.volume != null) {
      yield r'volume';
      yield serializers.serialize(
        object.volume,
        specifiedType: const FullType(double),
      );
    }
    if (object.recipientUsername != null) {
      yield r'recipientUsername';
      yield serializers.serialize(
        object.recipientUsername,
        specifiedType: const FullType(String),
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
    CreateShipmentRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CreateShipmentRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'weight':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(double),
          ) as double;
          result.weight = valueDes;
          break;
        case r'volume':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(double),
          ) as double;
          result.volume = valueDes;
          break;
        case r'recipientUsername':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.recipientUsername = valueDes;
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
  CreateShipmentRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CreateShipmentRequestBuilder();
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

