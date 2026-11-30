import 'package:flutter/material.dart';

void main() {
  runApp(const HelloApp());
}

class HelloApp extends StatelessWidget {
  const HelloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hello',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
      ),
      home: const HelloPage(),
    );
  }
}

class HelloPage extends StatefulWidget {
  const HelloPage({super.key});

  @override
  State<HelloPage> createState() => _HelloPageState();
}

class _HelloPageState extends State<HelloPage> {
  final _nameController = TextEditingController();
  String? _greeting;
  String? _error;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  void _sayHello() {
    final name = _nameController.text.trim();
    setState(() {
      if (name.isEmpty) {
        _greeting = null;
        _error = 'Please enter your name.';
      } else {
        _greeting = 'Hello $name!';
        _error = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Replace assets/images/logo.png to change this logo.
                  Image.asset(
                    'assets/images/logo.png',
                    key: const Key('logo'),
                    height: 120,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Hello',
                    textAlign: TextAlign.center,
                    style: textTheme.displayMedium,
                  ),
                  const SizedBox(height: 32),
                  TextField(
                    key: const Key('nameField'),
                    controller: _nameController,
                    textCapitalization: TextCapitalization.words,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => _sayHello(),
                    decoration: InputDecoration(
                      labelText: 'Your name',
                      border: const OutlineInputBorder(),
                      errorText: _error,
                    ),
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: _sayHello,
                    child: const Text('Say Hello'),
                  ),
                  const SizedBox(height: 32),
                  if (_greeting != null)
                    Text(
                      _greeting!,
                      key: const Key('greeting'),
                      textAlign: TextAlign.center,
                      style: textTheme.headlineMedium,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
