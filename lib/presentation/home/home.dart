import 'package:adkar_app/presentation/istighfar_counter/istighfarCounter.dart';
import 'package:adkar_app/styles/AppTextStyle.dart';
import 'package:adkar_app/widgets/Measures.dart';
import 'package:flutter_card_swiper/flutter_card_swiper.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/widgets.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.title});

  final String title;
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final CardSwiperController controller = CardSwiperController();

  // قائمة الأذكار الخاصة بك
  final List<Map<String, dynamic>> azkarList = [
    {
      'text': 'سُبْحَانَ اللَّهِ وَبِحَمْدِهِ، سُبْحَانَ اللَّهِ الْعَظِيمِ',
      'count': 3,
    },
    {
      'text': 'أَسْتَغْفِرُ اللَّهَ الْعَظِيمَ الَّذِي لَا إِلَهَ إِلَّا هُوَ الْحَيُّ الْقَيُّومُ وَأَتُوبُ إِلَيْهِ',
      'count': 3,
    },
    {
      'text': 'اللَّهُمَّ صَلِّ وَسَلِّمْ وَبَارِكْ عَلَى نَبِيِّنَا مُحَمَّدٍ',
      'count': 10,
    },
    {
      'text': 'لَا إِلَهَ إِلَّا أَنْتَ سُبْحَانَكَ إِنِّي كُنْتُ مِنَ الظَّالِمِينَ',
      'count': 1,
    },
  ];

  // متغير لتتبع الإندكس الحالي
  int currentIndex = 0;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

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
          Expanded(
            child: CardSwiper(
              controller: CardSwiperController(),
              isLoop: false,
              numberOfCardsDisplayed: 3,
              backCardOffset: Offset(0, 3),
              onSwipe: (previousIndex, targetIndex, direction) {
                if (targetIndex != null) {
                  setState(() {
                    currentIndex = targetIndex;
                  });
                }
                return true;
              },
              onEnd: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('تقبل الله طاعتكم، أتممت جميع الأذكار!'),
                  ),
                );
              },
              cardBuilder: (context, index, x, y) {
                return ZikrCard(
                  azkarList: azkarList,
                  index: index,
                  key: ValueKey(index),
                );
              },
              cardsCount: azkarList.length,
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

class ZikrCard extends StatefulWidget {
  const new({super.key, required this.azkarList, required this.index});
  final List<Map<String, dynamic>> azkarList;
  final int index;

  @override
  State<ZikrCard> createState() => _ZikrCardState();
}

class _ZikrCardState extends State<ZikrCard> {
  int counter = 0;
  bool isDone = false;
  @override
  Widget build(BuildContext context) {
    return Container(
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
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            children: [
              Spacer(),
              Text(
                widget.azkarList[widget.index]['text'] ?? '',
                style: AppTextStyles.heading,
              ),
              AppVerticalSpacing().mediam,
              Text(
                "${widget.azkarList[widget.index]['count'] ?? ''} مرات",
                style: AppTextStyles.heading,
              ),
              AppVerticalSpacing().mediam,
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    if (counter < widget.azkarList[widget.index]['count']) {
                      counter++;
                    } else if (counter ==
                        widget.azkarList[widget.index]['count']) {
                      isDone = true;
                    }
                  });
                },
                child: isDone
                    ? Text('تم')
                    : Column(
                        children: [
                          Text(
                            "${widget.azkarList[widget.index]['count'] ?? ''} مرات",
                          ),
                          Text("${counter}"),
                        ],
                      ),
              ),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
