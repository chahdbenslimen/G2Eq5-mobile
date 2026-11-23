import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/task_controller.dart';
import '../models/task.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final TextEditingController textController =
  TextEditingController();

  @override
  Widget build(BuildContext context) {

    // Accéder au contrôleur avec Provider.of
    final controller = Provider.of<TaskController>(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],

      appBar: AppBar(
        title: const Text(
          'My To-Do List',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            // Zone d'ajout d'une tâche
            Row(
              children: [

                Expanded(
                  child: TextField(
                    controller: textController,
                    decoration: InputDecoration(
                      hintText: 'Nouvelle tâche...',
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                ElevatedButton(
                  onPressed: () {
                    controller.addTask(textController.text);
                    textController.clear();
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
                  ),
                  child: const Icon(Icons.add),
                ),
              ],
            ),

            const SizedBox(height: 25),

            // Liste des tâches à faire
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Tâches à faire',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  '${controller.tasks.length}',
                  style: const TextStyle(
                    color: Colors.deepPurple,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            Expanded(
              child: ListView.builder(
                itemCount: controller.tasks.length,

                itemBuilder: (context, index) {
                  Task task = controller.tasks[index];

                  return Card(
                    child: ListTile(
                      title: Text(task.title),

                      trailing: IconButton(
                        icon: const Icon(
                          Icons.check_circle,
                          color: Colors.green,
                        ),

                        onPressed: () {
                          controller.completeTask(task);
                        },
                      ),
                    ),
                  );
                },
              ),
            ),

            const Divider(),

            // Liste des tâches terminées
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                const Text(
                  'Tâches terminées',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  '${controller.completedTasks.length}',
                  style: const TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            Expanded(
              child: ListView.builder(
                itemCount: controller.completedTasks.length,

                itemBuilder: (context, index) {
                  Task task = controller.completedTasks[index];

                  return Card(
                    child: ListTile(
                      title: Text(
                        task.title,
                        style: const TextStyle(
                          decoration: TextDecoration.lineThrough,
                          color: Colors.grey,
                        ),
                      ),

                      trailing: IconButton(
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.red,
                        ),

                        onPressed: () {
                          controller.deleteTask(task);
                        },
                      ),
                    ),
                  );
                },
              ),
            ),

            // Bouton bonus : tout effacer
            ElevatedButton.icon(
              onPressed: controller.completedTasks.isEmpty
                  ? null
                  : () {
                controller.clearCompletedTasks();
              },

              icon: const Icon(Icons.delete_sweep),

              label: const Text('Tout effacer'),

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}