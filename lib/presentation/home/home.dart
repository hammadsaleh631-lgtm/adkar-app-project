import 'package:adkar_app/presentation/istighfar_counter/istighfarCounter.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});

  final String title;
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      drawer: Drawer(
        child: Column(
          children: [
            SizedBox(height: 25),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Istighfarcounter(title: "أذكر الله"),
                  ),
                );
              },
              child: Text('عداد الإستغفار'),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Istighfarcounter(title: "أذكر الله"),
                  ),
                );
              },
              child: Text('عداد الإستغفار'),
            ),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Istighfarcounter(title: "أذكر الله"),
                  ),
                );
              },
              child: Text('عداد الإستغفار'),
            ),
          ],
        ),
      ),
      body: Center(child: Text("مرحبا")),
    );
  }
}
