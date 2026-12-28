import 'package:adkar_app/presentation/home/home.dart';
import 'package:adkar_app/presentation/istighfar_counter/istighfarCounter.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.green)),
      home: const HomePage(title: 'أذكر الله'),
    );
  }
}
