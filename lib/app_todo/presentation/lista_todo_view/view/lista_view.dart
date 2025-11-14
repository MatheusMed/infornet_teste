import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infornert_teste/app_todo/presentation/lista_todo_view/controllers/lista_controller.dart';

class ListaView extends StatefulWidget {
  const ListaView({super.key});

  @override
  State<ListaView> createState() => _ListaViewState();
}

class _ListaViewState extends State<ListaView> {
  final _controller = Get.find<ListaController>();

  @override
  void initState() {
    super.initState();

    _controller.getAllTodo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('')),
      body: Container(),
    );
  }
}
