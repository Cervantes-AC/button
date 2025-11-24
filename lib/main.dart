import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// The main app widget
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override0
  Widget buil d(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Button Change Color'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// The main stateful widget holding counter and background color logic
class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  // List of colors to cycle through for the background
  final List<Color> _colors = [
    Colors.white,
    Colors.blue,
    Colors.green,
    Colors.yellow,
    Colors.red,
    Colors.purple,
    Colors.orange,
    Colors.black,
  ];
  // Variable to store the current background color
  Color _bgColor = Colors.white;

  /// Function called when FloatingActionButton "+" is pressed
  /// - Increases the counter
  /// - Updates the background color by cycling through _colors list
  void _incrementCounter() {
    setState(() {
      _counter++;
      // Use modulus (%) to loop around the _colors list when counter exceeds its length
      _bgColor = _colors[_counter % _colors.length];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      // The Scaffold's background color updates each time "+" is pressed
      backgroundColor: _bgColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('You have pushed the button this many times:'),
            // Displays the current counter value
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      // The floating action button "+"
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,  // Calls the increment/cycle function
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
