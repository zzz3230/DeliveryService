// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_warehouse_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CreateWarehouseRequest extends CreateWarehouseRequest {
  @override
  final String? warehouseName;
  @override
  final String? address;

  factory _$CreateWarehouseRequest(
          [void Function(CreateWarehouseRequestBuilder)? updates]) =>
      (CreateWarehouseRequestBuilder()..update(updates))._build();

  _$CreateWarehouseRequest._({this.warehouseName, this.address}) : super._();
  @override
  CreateWarehouseRequest rebuild(
          void Function(CreateWarehouseRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CreateWarehouseRequestBuilder toBuilder() =>
      CreateWarehouseRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreateWarehouseRequest &&
        warehouseName == other.warehouseName &&
        address == other.address;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, warehouseName.hashCode);
    _$hash = $jc(_$hash, address.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CreateWarehouseRequest')
          ..add('warehouseName', warehouseName)
          ..add('address', address))
        .toString();
  }
}

class CreateWarehouseRequestBuilder
    implements Builder<CreateWarehouseRequest, CreateWarehouseRequestBuilder> {
  _$CreateWarehouseRequest? _$v;

  String? _warehouseName;
  String? get warehouseName => _$this._warehouseName;
  set warehouseName(String? warehouseName) =>
      _$this._warehouseName = warehouseName;

  String? _address;
  String? get address => _$this._address;
  set address(String? address) => _$this._address = address;

  CreateWarehouseRequestBuilder() {
    CreateWarehouseRequest._defaults(this);
  }

  CreateWarehouseRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _warehouseName = $v.warehouseName;
      _address = $v.address;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CreateWarehouseRequest other) {
    _$v = other as _$CreateWarehouseRequest;
  }

  @override
  void update(void Function(CreateWarehouseRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreateWarehouseRequest build() => _build();

  _$CreateWarehouseRequest _build() {
    final _$result = _$v ??
        _$CreateWarehouseRequest._(
          warehouseName: warehouseName,
          address: address,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
