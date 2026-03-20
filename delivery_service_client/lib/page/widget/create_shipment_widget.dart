import 'package:flutter/material.dart';

class CreateShipmentWidget extends StatefulWidget {
  const CreateShipmentWidget({super.key});

  @override
  State<StatefulWidget> createState() {
    return _CreateShipmentWidgetState();
  }
}

class _CreateShipmentWidgetState extends State<CreateShipmentWidget> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 200,
      child: Column(
        children: const [
          TextField(decoration: InputDecoration(labelText: "Получатель")),
          SizedBox(height: 16),
          TextField(decoration: InputDecoration(labelText: "ID склада")),
        ],
      ),
    );
  }
}
