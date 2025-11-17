import 'package:flutter/material.dart';
import 'package:samu_lite/data/notifers.dart';

class NavBar extends StatefulWidget {
  const NavBar({super.key});

  @override
  State<NavBar> createState() => _NavBarState();
}

class _NavBarState extends State<NavBar> {
  int selectedIndex = 0;

  void selectIcon(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  final List<IconData> icons = [
    Icons.home,
    Icons.shop,
    // Icons.favorite,
    Icons.settings,
    Icons.person,
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        height: 60.0,
        padding: const EdgeInsets.all(8.0),
        margin: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 8.0),
        decoration: BoxDecoration(
          color: Colors.purple,
          borderRadius: BorderRadius.circular(24.0),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(icons.length, (index) {
            final bool isSelected = selectedIndex == index;
            return ValueListenableBuilder(
              valueListenable: selectedPageNotifier,
              builder: (context, selectedPage, child) {
                return GestureDetector(
                  onTap: () => {
                    selectIcon(index),
                    selectedPageNotifier.value = index
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSelected ? Colors.white : Colors.white.withOpacity(0.2),
                    ),
                    child: Icon(
                      icons[index],
                      color: isSelected ? Colors.purple : Colors.white,
                      size: isSelected ? 26 : 24,
                    ),
                  ),
                );
              }
            );
          }),
        ),
      ),
    );
  }
}
