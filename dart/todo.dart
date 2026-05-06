import 'dart:io';

void main() {
  List<String> tasks = [];

  while (true) {
    print("\n=== TO-DO LIST ===");
    print("1. View Tasks");
    print("2. Add Task");
    print("3. Remove Task");
    print("4. Exit");
    print("Choose an option:");

    String? choice = stdin.readLineSync()?.trim();

    switch (choice) {
      case '1':
        viewTasks(tasks);
        break;
      case '2':
        addTask(tasks);
        break;
      case '3':
        removeTask(tasks);
        break;
      case '4':
        print("Goodbye!");
        return;
      default:
        print("Invalid option. Try again.");
    }
  }
}

void viewTasks(List<String> tasks) {
  print("\n=== VIEW TASKS ===");
  if (tasks.isEmpty) {
    print("No tasks yet.");
  } else {
    for (int i = 0; i < tasks.length; i++) {
      print("${i + 1}. ${tasks[i]}");
    }
  }
}

void addTask(List<String> tasks) {
  print("Enter new task:");
  String? task = stdin.readLineSync()?.trim();

  if (task != null && task.isNotEmpty) {
    tasks.add(task);
    print("Task added!");
  } else {
    print("Task cannot be empty.");
  }
}

void removeTask(List<String> tasks) {
  if (tasks.isEmpty) {
    print("No tasks to remove.");
    return;
  }

  viewTasks(tasks);
  print("Enter task number to remove:");

  String? input = stdin.readLineSync()?.trim();
  int? index = int.tryParse(input ?? '');

  if (index != null && index > 0 && index <= tasks.length) {
    tasks.removeAt(index - 1);
    print("Task removed!");
  } else {
    print("Invalid task number.");
  }
}