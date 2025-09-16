import 'package:flutter/material.dart';
import 'services/native_bridge.dart';
import 'viewmodel/method_channel_view_model.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MethodChannel MVVM',
      theme: ThemeData(useMaterial3: true),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final MethodChannelViewModel vm;

  @override
  void initState() {
    super.initState();
    vm = MethodChannelViewModel(NativeBridge());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('[ATIVIDADE 2] MethodChannel')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton(
              onPressed: vm.onShowToastPressed,
              child: const Text('Mostrar Toast'),
            ),
            const SizedBox(height: 16),
            OutlinedButton(
              onPressed: vm.onShowAlertPressed,
              child: const Text('Mostrar AlertDialog'),
            ),
          ],
        ),
      ),
    );
  }
}
