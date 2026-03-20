import 'package:flutter/material.dart';
import 'package:delivery_service_client/helper.dart';
import 'package:openapi/openapi.dart';

class ShipmentWidget extends StatefulWidget {
  const ShipmentWidget({super.key, required this.shipment});

  final ShipmentView shipment;

  @override
  State<StatefulWidget> createState() {
    return _ShipmentWidgetState();
  }
}

class _ShipmentWidgetState extends State<ShipmentWidget> {
  @override
  Widget build(BuildContext context) {
    return
      Container(
        padding: EdgeInsets.all(30),
        margin: EdgeInsets.all(10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.amber,
        ),
        child: Column(
          children: [
            Text(context.loc.shipment_no(widget.shipment.trackingNumber ?? "ERROR")),
            Row(
              children: [
                Text("${context.loc.status}: "),
                Text(
                  widget.shipment.currentStatus?.name ?? "ERROR",
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
            Row(children: []),
          ],
        ),
    );
  }
}
