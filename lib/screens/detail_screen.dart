import 'package:flutter/material.dart';

import '../models/task.dart';

class DetailScreen extends StatefulWidget {
  const DetailScreen({super.key, required this.task});

  final Task task;

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  late final AppLifecycleListener _app;

  @override
  void initState() {
    super.initState();
    _app = AppLifecycleListener(onPause: () => debugPrint('App: paused'));
    debugPrint('Detail: initState');
  }

  @override
  void dispose() {
    _app.dispose();
    debugPrint('Detail: dispose');
    super.dispose();
  }

  void _done() => Navigator.pop<bool>(context, true);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail · 67132357')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                widget.task.title,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 8),
              Text(widget.task.status),
              const SizedBox(height: 16),
              FilledButton(onPressed: _done, child: const Text('Mark done')),
            ],
          ),
        ),
      ),
    );
  }
}
