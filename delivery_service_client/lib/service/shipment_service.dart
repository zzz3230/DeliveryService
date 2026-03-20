import 'package:openapi/openapi.dart';

abstract class ShipmentService {
  Future<List<ShipmentView>> getMyShipments();
  Future<ShipmentDto> createShipment();
}