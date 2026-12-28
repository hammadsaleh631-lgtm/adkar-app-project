import 'package:material_ui/material_ui.dart';

class Istighfarcounter extends StatefulWidget {
  const Istighfarcounter({super.key, required this.title});

  final String title;

  @override
  State<Istighfarcounter> createState() => _IstighfarcounterState();
}

class _IstighfarcounterState extends State<Istighfarcounter> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('عداد الإستغفار : أستغفر الله'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
