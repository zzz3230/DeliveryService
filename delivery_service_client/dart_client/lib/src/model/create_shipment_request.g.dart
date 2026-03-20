// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_shipment_request.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$CreateShipmentRequest extends CreateShipmentRequest {
  @override
  final double? weight;
  @override
  final double? volume;
  @override
  final String? recipientUsername;
  @override
  final int? warehouseId;

  factory _$CreateShipmentRequest(
          [void Function(CreateShipmentRequestBuilder)? updates]) =>
      (CreateShipmentRequestBuilder()..update(updates))._build();

  _$CreateShipmentRequest._(
      {this.weight, this.volume, this.recipientUsername, this.warehouseId})
      : super._();
  @override
  CreateShipmentRequest rebuild(
          void Function(CreateShipmentRequestBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  CreateShipmentRequestBuilder toBuilder() =>
      CreateShipmentRequestBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is CreateShipmentRequest &&
        weight == other.weight &&
        volume == other.volume &&
        recipientUsername == other.recipientUsername &&
        warehouseId == other.warehouseId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, weight.hashCode);
    _$hash = $jc(_$hash, volume.hashCode);
    _$hash = $jc(_$hash, recipientUsername.hashCode);
    _$hash = $jc(_$hash, warehouseId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'CreateShipmentRequest')
          ..add('weight', weight)
          ..add('volume', volume)
          ..add('recipientUsername', recipientUsername)
          ..add('warehouseId', warehouseId))
        .toString();
  }
}

class CreateShipmentRequestBuilder
    implements Builder<CreateShipmentRequest, CreateShipmentRequestBuilder> {
  _$CreateShipmentRequest? _$v;

  double? _weight;
  double? get weight => _$this._weight;
  set weight(double? weight) => _$this._weight = weight;

  double? _volume;
  double? get volume => _$this._volume;
  set volume(double? volume) => _$this._volume = volume;

  String? _recipientUsername;
  String? get recipientUsername => _$this._recipientUsername;
  set recipientUsername(String? recipientUsername) =>
      _$this._recipientUsername = recipientUsername;

  int? _warehouseId;
  int? get warehouseId => _$this._warehouseId;
  set warehouseId(int? warehouseId) => _$this._warehouseId = warehouseId;

  CreateShipmentRequestBuilder() {
    CreateShipmentRequest._defaults(this);
  }

  CreateShipmentRequestBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _weight = $v.weight;
      _volume = $v.volume;
      _recipientUsername = $v.recipientUsername;
      _warehouseId = $v.warehouseId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(CreateShipmentRequest other) {
    _$v = other as _$CreateShipmentRequest;
  }

  @override
  void update(void Function(CreateShipmentRequestBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  CreateShipmentRequest build() => _build();

  _$CreateShipmentRequest _build() {
    final _$result = _$v ??
        _$CreateShipmentRequest._(
          weight: weight,
          volume: volume,
          recipientUsername: recipientUsername,
          warehouseId: warehouseId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
