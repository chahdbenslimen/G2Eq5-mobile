import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskController extends ChangeNotifier {

  // Liste des tâches à faire
  List<Task> tasks = [];

  // Liste des tâches terminées
  List<Task> completedTasks = [];

  // Ajouter une tâche
  void addTask(String title) {
    if (title.isNotEmpty) {
      tasks.add(Task(title: title));
      notifyListeners();
    }
  }

  // Terminer une tâche
  void completeTask(Task task) {
    tasks.remove(task);
    task.isCompleted = true;
    completedTasks.add(task);
    notifyListeners();
  }

  // Supprimer une tâche terminée
  void deleteTask(Task task) {
    completedTasks.remove(task);
    notifyListeners();
  }

  // Tout effacer
  void clearCompletedTasks() {
    completedTasks.clear();
    notifyListeners();
  }
}