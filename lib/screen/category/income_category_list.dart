import 'package:flutter/material.dart';
import 'package:project_app_1/db/category/category_db.dart';

import '../../models/category_model/category_model.dart';

class IncomeCategoryList extends StatelessWidget {
  const IncomeCategoryList({super.key});

  @override
  Widget build(BuildContext context) {

    return ValueListenableBuilder(
      valueListenable: CategoryDB().incomeCategoryListListeners,
      builder: (BuildContext ctx, List<CategoryModel> newList , Widget? _) {
        return ListView.separated(
            itemBuilder: (ctx, index){
              final category = newList[index];
              return Card(
                child: ListTile(
                  title: Text(category.name),
                  trailing: IconButton(
                      onPressed: (){
                        CategoryDB.instance.deleteCategory(category.id);
                      },
                      icon: Icon(Icons.delete_outline)
                  ),
                ),
              );
            },
            separatorBuilder: (ctx,index) {
              return SizedBox(height: 10,);
            },
            itemCount: newList.length
        );
      }
    );
  }
}
