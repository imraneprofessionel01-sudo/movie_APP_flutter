import 'package:flutter/material.dart';

import '../models/task.dart';

class TodoPage extends StatefulWidget {
  final List<Task> tasks;

  const TodoPage({super.key, required this.tasks});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final TextEditingController _controller = TextEditingController();

  void addTask() {
    if (_controller.text.trim().isNotEmpty) {
      setState(() {
        widget.tasks.add(Task(title: _controller.text.trim()));
        _controller.clear();
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final done = widget.tasks.where((task) => task.isDone).length;
    return Scaffold(
      appBar: AppBar(
        title: const Text('My plans'),
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$done of ${widget.tasks.length} completed',
                    style: const TextStyle(
                        color: Color(0xFF667085),
                        fontWeight: FontWeight.w600)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        onSubmitted: (_) => addTask(),
                        decoration: const InputDecoration(
                          hintText: 'Add a movie night plan',
                          filled: true,
                          fillColor: Colors.white,
                          prefixIcon: Icon(Icons.add_task),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    FilledButton(
                      onPressed: addTask,
                      style: FilledButton.styleFrom(
                          minimumSize: const Size(54, 54)),
                      child: const Icon(Icons.add),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Expanded(
                  child: widget.tasks.isEmpty
                      ? const Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.inbox_outlined,
                                  size: 64, color: Color(0xFF98A2B3)),
                              SizedBox(height: 12),
                              Text('No plans yet',
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700)),
                            ],
                          ),
                        )
                      : ListView.separated(
                          itemCount: widget.tasks.length,
                          separatorBuilder: (_, _) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final task = widget.tasks[index];
                            return Container(
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                    color: const Color(0xFFE6EAF2)),
                              ),
                              child: CheckboxListTile(
                                value: task.isDone,
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                                title: Text(
                                  task.title,
                                  style: TextStyle(
                                    decoration: task.isDone
                                        ? TextDecoration.lineThrough
                                        : null,
                                    color: task.isDone
                                        ? const Color(0xFF98A2B3)
                                        : const Color(0xFF101828),
                                  ),
                                ),
                                secondary: IconButton(
                                  tooltip: 'Delete',
                                  icon: const Icon(Icons.close),
                                  onPressed: () => setState(
                                      () => widget.tasks.removeAt(index)),
                                ),
                                onChanged: (value) => setState(
                                    () => task.isDone = value ?? false),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
