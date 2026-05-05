import 'package:flutter/material.dart';
import 'package:project_app_1/screen/Home/screen_home.dart';

class MoneyBottomNavigation extends StatelessWidget {
  const MoneyBottomNavigation({super.key});



  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: ScreenHome.selectedIndexNotifier,
      builder: (BuildContext ctx,int updatedIndex, Widget? _) {
        return BottomNavigationBar(
          onTap: (newIndex) {
            ScreenHome.selectedIndexNotifier.value = newIndex;
          },
          currentIndex: updatedIndex,
          selectedItemColor: Colors.purple,
          unselectedItemColor: Colors.grey,
          items: [
            BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                label: 'Transaction'),
            BottomNavigationBarItem(
                icon: Icon(Icons.category_outlined),
                label: 'Category')
          ],
        );
      }
    );
  }
}
