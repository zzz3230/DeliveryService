import 'package:delivery_service_client/model/shipment_model.dart';
import 'package:delivery_service_client/page/widget/create_shipment_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:delivery_service_client/model/test_model.dart';
import 'package:delivery_service_client/page/widget/shipment_widget.dart';
import 'package:delivery_service_client/service/user_service.dart';

class ClientMainPage extends StatefulWidget {
  const ClientMainPage({super.key});

  @override
  State<StatefulWidget> createState() {
    return _ClientMainPageState();
  }
}

class _ClientMainPageState extends State<ClientMainPage> {
  String? qrcode;
  bool gettingQRCode = false;

  void loadQrcode() async {
    UserService userService = context.read<UserService>();

    if (qrcode != null || gettingQRCode) return;

    setState(() {
      gettingQRCode = true;
    });

    var userQrcode = await userService.getQrcode();

    setState(() {
      qrcode = userQrcode;
      gettingQRCode = false;
    });
  }

  @override
  void initState() {
    super.initState();
    context.read<ShipmentModel>().refreshMyShipments();
  }

  @override
  Widget build(BuildContext context) {

    final shipmentModel = context.watch<ShipmentModel>();

    return Padding(
      padding: EdgeInsets.all(10),
      child: Row(
        children: [
          Column(
            children: [
              if (!gettingQRCode)
                ElevatedButton(
                  onPressed: qrcode == null
                      ? loadQrcode
                      : () {
                          setState(() {
                            qrcode = null;
                          });
                        },
                  child: Text(
                    qrcode == null
                        ? "Показать персональный код"
                        : "Скрыть персональный код",
                  ),
                )
              else
                CircularProgressIndicator(),

              if (qrcode != null) Text("Your code: $qrcode"),

              SizedBox(height: 20),

              ElevatedButton(onPressed: () {}, child: Text("Создать отправку")),

              ElevatedButton(
                onPressed: () {
                  shipmentModel.refreshMyShipments();
                },
                child: Text("Refresh"),
              ),


              Row(
                children: [
                  CreateShipmentWidget()
                ],
              )

            ],
          ),
          Column(children: shipmentModel.getMyShipments().where((s){return s != null;}).map((s) {
            return ShipmentWidget(shipment: s!);
          }).toList()),
        ],
      ),
    );
  }
}
