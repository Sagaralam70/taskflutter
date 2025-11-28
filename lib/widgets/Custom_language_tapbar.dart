import 'package:flutter/material.dart';
import '../utils/App_String_text/String_text.dart';

class CustomTapBar extends StatefulWidget {
  const CustomTapBar({super.key});

  @override
  State<CustomTapBar> createState() => _CustomTapBarState();
}

class _CustomTapBarState extends State<CustomTapBar> {
  int selectedIndex = 0;

  final List<String> tabs = [
    AppString.all,
    AppString.chinese,
    AppString.english,
    AppString.maths,
    AppString.chemistry,
  ];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: List.generate(tabs.length, (index) {
          bool isSelected = selectedIndex == index;
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: isSelected ? Color(0xffE5F5FF) : Colors.white,
              ),
              child: Text(
                tabs[index],
                style: TextStyle(
                  color: isSelected ? Colors.blue : Colors.grey.shade700,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
