import 'package:flutter/material.dart';
import 'package:project_app_1/db/category/category_db.dart';
import 'package:project_app_1/models/category_model/category_model.dart';
import 'package:project_app_1/screen/Home/widgets/bottom_Navigation.dart';
import 'package:project_app_1/screen/Transaction/add_transaction/screen_add_transaction.dart';
import 'package:project_app_1/screen/Transaction/screen_transactions.dart';
import 'package:project_app_1/screen/category/category_add_popup.dart';
import 'package:project_app_1/screen/category/screen_category.dart';

class ScreenHome extends StatelessWidget {
   ScreenHome({super.key});

  static ValueNotifier<int> selectedIndexNotifier = ValueNotifier(0);

  final _pages = [
    ScreenTransactions(),
    ScreenCategory(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.grey[300],
      appBar: AppBar(
        backgroundColor: Colors.purple,
        centerTitle: true,
        title: Text(
          'MONEY MANAGER',
          style: TextStyle(
            color: Colors.white
          ),
        ),
      ),
      bottomNavigationBar: MoneyBottomNavigation(),
      body: SafeArea(
          child: ValueListenableBuilder(
              valueListenable: selectedIndexNotifier,
              builder: (BuildContext context,int updatedIndex, _) {
                return _pages[updatedIndex];
              }
              )
      ),
      
      floatingActionButton: FloatingActionButton(
           onPressed: () {
            if(selectedIndexNotifier.value == 0) {
              print('Add Transaction');
              
              Navigator.of(context).pushNamed(ScreenAddTransaction.routeName);

              
            } else {
              print('Add Category');

              showCategoryAddPopup(context);

            }
          },
        child: Icon(Icons.add),
      ),
      
    );
  }
}
