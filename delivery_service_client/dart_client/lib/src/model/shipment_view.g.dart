// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shipment_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ShipmentView extends ShipmentView {
  @override
  final String? trackingNumber;
  @override
  final int? senderUserId;
  @override
  final String? senderUsername;
  @override
  final int? recipientUserId;
  @override
  final String? recipientUsername;
  @override
  final Status? currentStatus;
  @override
  final int? warehouseId;

  factory _$ShipmentView([void Function(ShipmentViewBuilder)? updates]) =>
      (ShipmentViewBuilder()..update(updates))._build();

  _$ShipmentView._(
      {this.trackingNumber,
      this.senderUserId,
      this.senderUsername,
      this.recipientUserId,
      this.recipientUsername,
      this.currentStatus,
      this.warehouseId})
      : super._();
  @override
  ShipmentView rebuild(void Function(ShipmentViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ShipmentViewBuilder toBuilder() => ShipmentViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ShipmentView &&
        trackingNumber == other.trackingNumber &&
        senderUserId == other.senderUserId &&
        senderUsername == other.senderUsername &&
        recipientUserId == other.recipientUserId &&
        recipientUsername == other.recipientUsername &&
        currentStatus == other.currentStatus &&
        warehouseId == other.warehouseId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, trackingNumber.hashCode);
    _$hash = $jc(_$hash, senderUserId.hashCode);
    _$hash = $jc(_$hash, senderUsername.hashCode);
    _$hash = $jc(_$hash, recipientUserId.hashCode);
    _$hash = $jc(_$hash, recipientUsername.hashCode);
    _$hash = $jc(_$hash, currentStatus.hashCode);
    _$hash = $jc(_$hash, warehouseId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ShipmentView')
          ..add('trackingNumber', trackingNumber)
          ..add('senderUserId', senderUserId)
          ..add('senderUsername', senderUsername)
          ..add('recipientUserId', recipientUserId)
          ..add('recipientUsername', recipientUsername)
          ..add('currentStatus', currentStatus)
          ..add('warehouseId', warehouseId))
        .toString();
  }
}

class ShipmentViewBuilder
    implements Builder<ShipmentView, ShipmentViewBuilder> {
  _$ShipmentView? _$v;

  String? _trackingNumber;
  String? get trackingNumber => _$this._trackingNumber;
  set trackingNumber(String? trackingNumber) =>
      _$this._trackingNumber = trackingNumber;

  int? _senderUserId;
  int? get senderUserId => _$this._senderUserId;
  set senderUserId(int? senderUserId) => _$this._senderUserId = senderUserId;

  String? _senderUsername;
  String? get senderUsername => _$this._senderUsername;
  set senderUsername(String? senderUsername) =>
      _$this._senderUsername = senderUsername;

  int? _recipientUserId;
  int? get recipientUserId => _$this._recipientUserId;
  set recipientUserId(int? recipientUserId) =>
      _$this._recipientUserId = recipientUserId;

  String? _recipientUsername;
  String? get recipientUsername => _$this._recipientUsername;
  set recipientUsername(String? recipientUsername) =>
      _$this._recipientUsername = recipientUsername;

  Status? _currentStatus;
  Status? get currentStatus => _$this._currentStatus;
  set currentStatus(Status? currentStatus) =>
      _$this._currentStatus = currentStatus;

  int? _warehouseId;
  int? get warehouseId => _$this._warehouseId;
  set warehouseId(int? warehouseId) => _$this._warehouseId = warehouseId;

  ShipmentViewBuilder() {
    ShipmentView._defaults(this);
  }

  ShipmentViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _trackingNumber = $v.trackingNumber;
      _senderUserId = $v.senderUserId;
      _senderUsername = $v.senderUsername;
      _recipientUserId = $v.recipientUserId;
      _recipientUsername = $v.recipientUsername;
      _currentStatus = $v.currentStatus;
      _warehouseId = $v.warehouseId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ShipmentView other) {
    _$v = other as _$ShipmentView;
  }

  @override
  void update(void Function(ShipmentViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ShipmentView build() => _build();

  _$ShipmentView _build() {
    final _$result = _$v ??
        _$ShipmentView._(
          trackingNumber: trackingNumber,
          senderUserId: senderUserId,
          senderUsername: senderUsername,
          recipientUserId: recipientUserId,
          recipientUsername: recipientUsername,
          currentStatus: currentStatus,
          warehouseId: warehouseId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
