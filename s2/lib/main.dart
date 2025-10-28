import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// 1. Define the state (model)
class CounterModel extends ChangeNotifier {
  int counter = 0;

  void increment() {
    counter++;
    notifyListeners(); // Notify UI to rebuild
  }
}

void main() {
  runApp(
    // 2. Provide the state to widget tree
    ChangeNotifierProvider(create: (_) => CounterModel(), child: MyApp()),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: CounterScreen());
  }
}

class CounterScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // 3. Access the state anywhere
    final counterModel = Provider.of<CounterModel>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Provider Example')),
      body: Center(child: Text('Counter: ${counterModel.counter}')),
      floatingActionButton: FloatingActionButton(
        onPressed: counterModel.increment,
        child: Icon(Icons.add),
      ),
    );
  }
}
