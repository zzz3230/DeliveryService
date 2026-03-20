import 'package:delivery_service_client/model/shipment_model.dart';
import 'package:delivery_service_client/model/user_model.dart';
import 'package:delivery_service_client/page/client_main_page.dart';
import 'package:delivery_service_client/page/widget/shipment_widget.dart';
import 'package:delivery_service_client/service/mock/mock_shipment_service.dart';
import 'package:delivery_service_client/service/mock/mock_user_serivce.dart';
import 'package:delivery_service_client/service/shipment_service.dart';
import 'package:delivery_service_client/service/user_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:provider/provider.dart';

import 'l10n/app_localizations.dart';

void main() {
  runApp(MultiProvider(
      providers: [
        ChangeNotifierProvider(create:  (_) => UserModel(MockUserService())),
        ChangeNotifierProvider(create:  (_) => ShipmentModel(MockShipmentService())),
        //Provider(create: (_) => UserService())
      ],
      child: const MyApp()
  ),);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      localizationsDelegates: [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      supportedLocales: [
        Locale('en'),
        Locale('ru'),
        Locale('sv'),
      ],

      locale: Locale('en'),

      home: SelectionArea(child: const MyHomePage(title: 'Flutter Demo Home Page')),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body:
      DefaultTabController(
        length: 3,
        child: Scaffold(
          appBar: AppBar(
            bottom: TabBar(
              tabs: [
                Tab(text: "Client"),
                Tab(text: "Admin"),
                Tab(text: "Профиль"),
              ]
            ),
          ),
          body: TabBarView(
            children: [
              ClientMainPage(),
              ClientMainPage(),
              ClientMainPage(),
            ],
          ),
        ),
      )
    );
  }
}
