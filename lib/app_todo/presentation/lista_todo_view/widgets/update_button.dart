import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infornert_teste/app_todo/core/services/internet_verify/Internet_connection_service.dart';
import 'package:infornert_teste/app_todo/presentation/lista_todo_view/controllers/lista_controller.dart';

class UpdateButton extends StatelessWidget {
  final ListaController controller;

  const UpdateButton({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton.icon(
          onPressed: controller.isLoading.value
              ? null
              : () async {
                  controller.isLoading.value = true;

                  final hasInternet = await InternetConnectionService()
                      .hasInternet();

                  if (hasInternet) {
                    await controller.getAllTodo();
                  } else {
                    await controller.getAllTodoOffline();
                  }

                  controller.isLoading.value = false;
                },
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          icon: controller.isLoading.value
              ? const SizedBox(
                  height: 22,
                  width: 22,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.refresh),
          label: Text(
            controller.isLoading.value ? "Atualizando..." : "Atualizar",
            style: const TextStyle(fontSize: 18),
          ),
        ),
      );
    });
  }
}
