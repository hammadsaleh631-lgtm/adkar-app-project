import 'package:adkar_app/presentation/home/home.dart';
import 'package:adkar_app/presentation/istighfar_counter/istighfarCounter.dart';
import 'package:adkar_app/widgets/sidebar.dart';
import 'package:awesome_drawer_bar/awesome_drawer_bar.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final _drawerController = AwesomeDrawerBarController();
  MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.green)),
      home: AwesomeDrawerBar(
        controller: _drawerController,
        menuScreen: Sidebar(),
        mainScreen: HomePage(
          title: "اذكر الله",
          toggle: _drawerController.toggle,
        ),
        borderRadius: 24.0,
        showShadow: true,
        type: StyleState.rotate3dOut,
        angle: -12.0,
        backgroundColor: Colors.grey.shade300,
        slideWidth: MediaQuery.of(context).size.width * 0.65,
        openCurve: Curves.fastOutSlowIn,
        closeCurve: Curves.bounceIn,
      ),
    );
  }
}
