// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipment_dto.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ShipmentDto extends ShipmentDto {
  @override
  final String? trackingNumber;
  @override
  final int? senderUserId;
  @override
  final int? recipientUserId;
  @override
  final Status? currentStatus;
  @override
  final int? warehouseId;

  factory _$ShipmentDto([void Function(ShipmentDtoBuilder)? updates]) =>
      (ShipmentDtoBuilder()..update(updates))._build();

  _$ShipmentDto._(
      {this.trackingNumber,
      this.senderUserId,
      this.recipientUserId,
      this.currentStatus,
      this.warehouseId})
      : super._();
  @override
  ShipmentDto rebuild(void Function(ShipmentDtoBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ShipmentDtoBuilder toBuilder() => ShipmentDtoBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ShipmentDto &&
        trackingNumber == other.trackingNumber &&
        senderUserId == other.senderUserId &&
        recipientUserId == other.recipientUserId &&
        currentStatus == other.currentStatus &&
        warehouseId == other.warehouseId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, trackingNumber.hashCode);
    _$hash = $jc(_$hash, senderUserId.hashCode);
    _$hash = $jc(_$hash, recipientUserId.hashCode);
    _$hash = $jc(_$hash, currentStatus.hashCode);
    _$hash = $jc(_$hash, warehouseId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ShipmentDto')
          ..add('trackingNumber', trackingNumber)
          ..add('senderUserId', senderUserId)
          ..add('recipientUserId', recipientUserId)
          ..add('currentStatus', currentStatus)
          ..add('warehouseId', warehouseId))
        .toString();
  }
}

class ShipmentDtoBuilder implements Builder<ShipmentDto, ShipmentDtoBuilder> {
  _$ShipmentDto? _$v;

  String? _trackingNumber;
  String? get trackingNumber => _$this._trackingNumber;
  set trackingNumber(String? trackingNumber) =>
      _$this._trackingNumber = trackingNumber;

  int? _senderUserId;
  int? get senderUserId => _$this._senderUserId;
  set senderUserId(int? senderUserId) => _$this._senderUserId = senderUserId;

  int? _recipientUserId;
  int? get recipientUserId => _$this._recipientUserId;
  set recipientUserId(int? recipientUserId) =>
      _$this._recipientUserId = recipientUserId;

  Status? _currentStatus;
  Status? get currentStatus => _$this._currentStatus;
  set currentStatus(Status? currentStatus) =>
      _$this._currentStatus = currentStatus;

  int? _warehouseId;
  int? get warehouseId => _$this._warehouseId;
  set warehouseId(int? warehouseId) => _$this._warehouseId = warehouseId;

  ShipmentDtoBuilder() {
    ShipmentDto._defaults(this);
  }

  ShipmentDtoBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _trackingNumber = $v.trackingNumber;
      _senderUserId = $v.senderUserId;
      _recipientUserId = $v.recipientUserId;
      _currentStatus = $v.currentStatus;
      _warehouseId = $v.warehouseId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ShipmentDto other) {
    _$v = other as _$ShipmentDto;
  }

  @override
  void update(void Function(ShipmentDtoBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ShipmentDto build() => _build();

  _$ShipmentDto _build() {
    final _$result = _$v ??
        _$ShipmentDto._(
          trackingNumber: trackingNumber,
          senderUserId: senderUserId,
          recipientUserId: recipientUserId,
          currentStatus: currentStatus,
          warehouseId: warehouseId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
