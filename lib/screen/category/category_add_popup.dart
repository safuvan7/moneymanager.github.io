import 'package:flutter/material.dart';
import 'package:project_app_1/db/category/category_db.dart';
import 'package:project_app_1/models/category_model/category_model.dart';

ValueNotifier<CategoryType> selectedCategoryNotifier =
     ValueNotifier(CategoryType.income);

Future<void> showCategoryAddPopup(BuildContext context) async {
  final _nameEditingController = TextEditingController();
  showDialog(
      context: context,
      builder: (ctx) {
        return SimpleDialog(
          title: Text('Add Category'),
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextFormField(
                controller: _nameEditingController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Category Name'
                ),
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  RadioButton(title: 'Income', type: CategoryType.income),
                  RadioButton(title: 'Expanse', type: CategoryType.expanse)
                ],
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                  onPressed: (){
                    final _name = _nameEditingController.text;
                    if(_name.isEmpty){
                      return;
                    }
                    final _type = selectedCategoryNotifier.value;
                    final _category = CategoryModel(
                        id: DateTime.now().millisecondsSinceEpoch.toString(),
                        name: _name,
                        type: _type
                    );

                    CategoryDB.instance.insertCategory(_category);
                    Navigator.of(ctx).pop();


                  },
                  child: Text('Add')
              ),
            )
          ],
        );
      },
  );
}


class RadioButton extends StatelessWidget {
  final String title;
  final CategoryType type;
  const RadioButton({
    super.key,
    required this.title,
    required this.type,
  });


  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ValueListenableBuilder(
          valueListenable: selectedCategoryNotifier,
          builder: (BuildContext ctx,CategoryType newCategory,Widget? _) {
            return Radio<CategoryType>(
              value: type,
              groupValue: newCategory,
              onChanged: (values) {
                if(values == null) {
                  return;
                }
                selectedCategoryNotifier.value = values;
                selectedCategoryNotifier.notifyListeners();
              },
            );
          }
        ),
        Text(title),
      ],
    );
  }
}
