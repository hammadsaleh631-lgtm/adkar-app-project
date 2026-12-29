import 'package:adkar_app/presentation/istighfar_counter/istighfarCounter.dart';
import 'package:adkar_app/styles/AppTextStyle.dart';
import 'package:adkar_app/widgets/Measures.dart';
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
      body: Column(
        children: [
          Row(
            children: [
              Spacer(),
              ElevatedButton(onPressed: () {}, child: Text("أذكار الصباح")),
              AppHorizontalSpacing().mediam,
              ElevatedButton(onPressed: () {}, child: Text("أذكار المساء")),
              AppHorizontalSpacing().mediam,
              ElevatedButton(onPressed: () {}, child: Text("أذكار النوم")),
              Spacer(),
            ],
          ),
          AppVerticalSpacing().large,
          Container(
            height: 200,
            width: 300,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(AppRadius.md),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha(60),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Center(
              child: Text("أدعية نبوية", style: AppTextStyles.heading),
            ),
          ),
          AppVerticalSpacing().large,
          Container(
            height: 200,
            width: 300,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppRadius.md),
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xff6c63ff), Color(0xff3f3d9e)],
              ),
            ),
            child: Center(child: Text("مساحة", style: AppTextStyles.heading)),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha(25),
              blurRadius: 12,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: BottomNavigationBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          items: [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: 'home'),
            BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          ],
        ),
      ),
    );
  }
}
