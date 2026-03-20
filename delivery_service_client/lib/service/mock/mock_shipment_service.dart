import 'package:delivery_service_client/service/shipment_service.dart';
import 'package:openapi/openapi.dart';

class MockShipmentService extends ShipmentService {
  @override
  Future<List<ShipmentView>> getMyShipments() {
    return Future.value([
      ShipmentView((b) {
        b.trackingNumber = "SHIP-${DateTime.now()}";
        b.senderUserId = 1;
        b.senderUsername = "senderUsername";
        b.recipientUserId = 2;
        b.recipientUsername = "recipientUsername";
        b.currentStatus = Status.WAITING_PICKUP;
        b.warehouseId = 1;
      })
    ]);
  }

  @override
  Future<ShipmentDto> createShipment() {
    // TODO: implement createShipment
    throw UnimplementedError();
  }

}