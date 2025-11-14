import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infornert_teste/app_todo/core/services/internet_verify/Internet_connection_service.dart';
import 'package:infornert_teste/app_todo/presentation/lista_todo_view/controllers/lista_controller.dart';
import 'package:infornert_teste/app_todo/presentation/lista_todo_view/view/widgets/todo_card.dart';
import 'package:infornert_teste/app_todo/presentation/lista_todo_view/view/widgets/update_button.dart';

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
    InternetConnectionService().listenInternetStatus().listen((
      hasInternet,
    ) async {
      if (hasInternet) {
        await _controller.getAllTodo();
      } else {
        await _controller.getAllTodoOffline();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey.shade800,
      appBar: AppBar(title: const Text('Minhas Tarefas'), centerTitle: true),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: UpdateButton(controller: _controller),
          ),

          Expanded(
            child: Obx(() {
              if (_controller.listaTodo.isEmpty) {
                return const Center(
                  child: Text(
                    "Nenhuma tarefa encontrada",
                    style: TextStyle(fontSize: 18),
                  ),
                );
              }

              return ListView.builder(
                physics: const BouncingScrollPhysics(),
                itemCount: _controller.listaTodo.length,
                itemBuilder: (_, index) {
                  final todo = _controller.listaTodo[index];
                  return TodoCard(todo: todo);
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
