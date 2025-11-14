import 'package:flutter/material.dart';
import 'package:get/route_manager.dart';
import 'package:infornert_teste/app_todo/core/DI/injector_di.dart';
import 'package:infornert_teste/app_todo/presentation/lista_todo_view/view/lista_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await InjectorDi.init();
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(body: ListaView()),
      theme: ThemeData.dark(),
    );
  }
}
