// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'warehouse_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$WarehouseDto extends WarehouseDto {
  @override
  final int? id;
  @override
  final String? name;
  @override
  final String? address;

  factory _$WarehouseDto([void Function(WarehouseDtoBuilder)? updates]) =>
      (WarehouseDtoBuilder()..update(updates))._build();

  _$WarehouseDto._({this.id, this.name, this.address}) : super._();
  @override
  WarehouseDto rebuild(void Function(WarehouseDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  WarehouseDtoBuilder toBuilder() => WarehouseDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is WarehouseDto &&
        id == other.id &&
        name == other.name &&
        address == other.address;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'WarehouseDto')
          ..add('id', id)
          ..add('name', name)
          ..add('address', address))
        .toString();
  }
}

class WarehouseDtoBuilder
    implements Builder<WarehouseDto, WarehouseDtoBuilder> {
  _$WarehouseDto? _$v;

  int? _id;
  int? get id => _$this._id;
  set id(int? id) => _$this._id = id;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _address;
  String? get address => _$this._address;
  set address(String? address) => _$this._address = address;

  WarehouseDtoBuilder() {
    WarehouseDto._defaults(this);
  }

  WarehouseDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _id = $v.id;
      _name = $v.name;
      _address = $v.address;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(WarehouseDto other) {
    _$v = other as _$WarehouseDto;
  }

  @override
  void update(void Function(WarehouseDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  WarehouseDto build() => _build();

  _$WarehouseDto _build() {
    final _$result = _$v ??
        _$WarehouseDto._(
          id: id,
          name: name,
          address: address,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
