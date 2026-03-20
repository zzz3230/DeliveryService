

import 'package:delivery_service_client/service/shipment_service.dart';
import 'package:delivery_service_client/service/user_service.dart';
import 'package:flutter/material.dart';
import 'package:openapi/openapi.dart';

class ShipmentModel extends ChangeNotifier {

  Future<List<ShipmentView>>? _myShipmentsFuture;
  List<ShipmentView>? _myShipments;

  final ShipmentService shipmentService;

  ShipmentModel(this.shipmentService);

  Future<List<ShipmentView>> _fetchMyShipments({bool force = false}) {

    if (force || _myShipmentsFuture == null) {

      _myShipmentsFuture = shipmentService.getMyShipments().then((data) {
        _myShipments = data;
        notifyListeners();
        return data;
      });

    }

    return _myShipmentsFuture!;
  }

  List<ShipmentView> getMyShipments() {
    return _myShipments ?? [];
  }

  Future<void> refreshMyShipments() async {
    await _fetchMyShipments(force: true);
  }
  Future<void> loadMyShipments() async {
    await _fetchMyShipments(force: false);
  }
}