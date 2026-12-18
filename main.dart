import 'package:flutter/material.dart';

void main() => runApp(const TaskApp());

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Task Demo',
        theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
        home: const TaskHome(),
      );
}

class TaskHome extends StatefulWidget {
  const TaskHome({super.key});
  @override
  State<TaskHome> createState() => _TaskHomeState();
}

class _TaskHomeState extends State<TaskHome> {
  final controller = TextEditingController();
  final tasks = <({String title, bool done})>[(title: 'Sample task', done: false)];
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: const Text('Tasks')),
        body: Column(children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(children: [
              Expanded(child: TextField(controller: controller, decoration: const InputDecoration(labelText: 'New task'))),
              IconButton(
                icon: const Icon(Icons.add),
                onPressed: () {
                  if (controller.text.trim().isEmpty) return;
                  setState(() => tasks.add((title: controller.text.trim(), done: false)));
                  controller.clear();
                },
              ),
            ]),
          ),
          Expanded(child: ListView.builder(
            itemCount: tasks.length,
            itemBuilder: (_, i) => CheckboxListTile(
              title: Text(tasks[i].title),
              value: tasks[i].done,
              onChanged: (v) => setState(() => tasks[i] = (title: tasks[i].title, done: v ?? false)),
            ),
          )),
        ]),
      );
}
