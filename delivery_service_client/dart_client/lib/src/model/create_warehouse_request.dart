//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'create_warehouse_request.g.dart';

/// CreateWarehouseRequest
///
/// Properties:
/// * [warehouseName] 
/// * [address] 
@BuiltValue()
abstract class CreateWarehouseRequest implements Built<CreateWarehouseRequest, CreateWarehouseRequestBuilder> {
  @BuiltValueField(wireName: r'warehouseName')
  String? get warehouseName;

  @BuiltValueField(wireName: r'address')
  String? get address;

  CreateWarehouseRequest._();

  factory CreateWarehouseRequest([void updates(CreateWarehouseRequestBuilder b)]) = _$CreateWarehouseRequest;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(CreateWarehouseRequestBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<CreateWarehouseRequest> get serializer => _$CreateWarehouseRequestSerializer();
}

class _$CreateWarehouseRequestSerializer implements PrimitiveSerializer<CreateWarehouseRequest> {
  @override
  final Iterable<Type> types = const [CreateWarehouseRequest, _$CreateWarehouseRequest];

  @override
  final String wireName = r'CreateWarehouseRequest';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    CreateWarehouseRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.warehouseName != null) {
      yield r'warehouseName';
      yield serializers.serialize(
        object.warehouseName,
        specifiedType: const FullType(String),
      );
    }
    if (object.address != null) {
      yield r'address';
      yield serializers.serialize(
        object.address,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    CreateWarehouseRequest object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required CreateWarehouseRequestBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'warehouseName':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.warehouseName = valueDes;
          break;
        case r'address':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.address = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  CreateWarehouseRequest deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = CreateWarehouseRequestBuilder();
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

