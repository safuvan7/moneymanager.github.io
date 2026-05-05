import 'package:flutter/material.dart';
import 'package:project_app_1/db/category/category_db.dart';
import 'package:project_app_1/screen/category/expanse_category_list.dart';
import 'package:project_app_1/screen/category/income_category_list.dart';

class ScreenCategory extends StatefulWidget {
  const ScreenCategory({super.key});

  @override
  State<ScreenCategory> createState() => _ScreenCategoryState();
}

class _ScreenCategoryState extends State<ScreenCategory> with SingleTickerProviderStateMixin {

  late TabController _tabController;

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    CategoryDB().refreshUI();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        TabBar(
            controller: _tabController,
            labelColor: Colors.black,
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: 'INCOME',),
              Tab(text: 'EXPANSE',),
            ]
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
              children: [
                IncomeCategoryList(),
                ExpanseCategoryList()
              ],
          ),
        )
      ],
    );
  }
}
