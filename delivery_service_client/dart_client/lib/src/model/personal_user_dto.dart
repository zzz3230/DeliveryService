//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:openapi/src/model/role.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'personal_user_dto.g.dart';

/// PersonalUserDto
///
/// Properties:
/// * [id] 
/// * [username] 
/// * [role] 
/// * [personalCode] 
@BuiltValue()
abstract class PersonalUserDto implements Built<PersonalUserDto, PersonalUserDtoBuilder> {
  @BuiltValueField(wireName: r'id')
  int? get id;

  @BuiltValueField(wireName: r'username')
  String? get username;

  @BuiltValueField(wireName: r'role')
  Role? get role;
  // enum roleEnum {  CLIENT,  COURIER,  OPERATOR,  MANAGER,  SUPERVISOR,  ADMIN,  };

  @BuiltValueField(wireName: r'personalCode')
  String? get personalCode;

  PersonalUserDto._();

  factory PersonalUserDto([void updates(PersonalUserDtoBuilder b)]) = _$PersonalUserDto;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(PersonalUserDtoBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<PersonalUserDto> get serializer => _$PersonalUserDtoSerializer();
}

class _$PersonalUserDtoSerializer implements PrimitiveSerializer<PersonalUserDto> {
  @override
  final Iterable<Type> types = const [PersonalUserDto, _$PersonalUserDto];

  @override
  final String wireName = r'PersonalUserDto';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    PersonalUserDto object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    if (object.id != null) {
      yield r'id';
      yield serializers.serialize(
        object.id,
        specifiedType: const FullType(int),
      );
    }
    if (object.username != null) {
      yield r'username';
      yield serializers.serialize(
        object.username,
        specifiedType: const FullType(String),
      );
    }
    if (object.role != null) {
      yield r'role';
      yield serializers.serialize(
        object.role,
        specifiedType: const FullType(Role),
      );
    }
    if (object.personalCode != null) {
      yield r'personalCode';
      yield serializers.serialize(
        object.personalCode,
        specifiedType: const FullType(String),
      );
    }
  }

  @override
  Object serialize(
    Serializers serializers,
    PersonalUserDto object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required PersonalUserDtoBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.id = valueDes;
          break;
        case r'username':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.username = valueDes;
          break;
        case r'role':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(Role),
          ) as Role;
          result.role = valueDes;
          break;
        case r'personalCode':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.personalCode = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  PersonalUserDto deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = PersonalUserDtoBuilder();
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

