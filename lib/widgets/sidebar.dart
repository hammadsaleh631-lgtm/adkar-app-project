import 'package:adkar_app/styles/AppTextStyle.dart';
import 'package:adkar_app/widgets/Measures.dart';
import 'package:material_ui/material_ui.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({this.onClose, Key? key}) : super(key: key);
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: .maxFinite,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: AlignmentGeometry.topLeft,
            end: AlignmentGeometry.bottomRight,
            colors: [Color(0xff0f4c3a), Color(0xff1b7a5c)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: EdgeInsetsGeometry.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 150,
                  width: 150,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    gradient: LinearGradient(
                      colors: [Colors.green, Colors.lightGreenAccent],
                    ),
                  ),
                  child: Center(
                    child: Text(
                      "AdkarAPP",
                      style: AppTextStyles.heading.copyWith(
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                AppVerticalSpacing().large,
                Divider(color: Colors.white24),
                AppVerticalSpacing().large,
                _SidebarItem(lable: 'الرئيسية'),
                _SidebarItem(icon: Icons.star, lable: 'المفضلة'),
                _SidebarItem(
                  icon: Icons.motion_photos_on_outlined,
                  lable: 'عداد الإستغفار',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SidebarItem extends StatefulWidget {
  _SidebarItem({this.lable, this.color, this.icon, Key? key}) : super(key: key);
  final Color? color;
  final String? lable;
  final IconData? icon;

  @override
  State<_SidebarItem> createState() => _SidebarItemState();
}

class _SidebarItemState extends State<_SidebarItem> {
  Color hoverColor = Colors.black.withAlpha(10);
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 300,
      child: AnimatedContainer(
        margin: EdgeInsets.only(bottom: 5),
        duration: const Duration(milliseconds: 220),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          color: isHovered ? Colors.green.withAlpha(50) : Colors.transparent,
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(28),
            hoverColor: Colors.transparent,
            splashColor: Colors.green.withAlpha(50),
            onTap: () {},
            onHover: (value) {
              setState(() {
                isHovered = value;
              });
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Icon(
                    widget.icon ?? Icons.home,
                    color: widget.color ?? Colors.white,
                  ),
                  AppHorizontalSpacing().mediam,
                  Text(
                    widget.lable ?? "Lable",
                    style: AppTextStyles.heading.copyWith(
                      color: widget.color ?? Colors.white,
                    ),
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
