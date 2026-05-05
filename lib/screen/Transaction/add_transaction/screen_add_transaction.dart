import 'package:flutter/material.dart';
import 'package:project_app_1/db/category/category_db.dart';
import 'package:project_app_1/db/transaction/transaction_db.dart';
import 'package:project_app_1/models/category_model/category_model.dart';
import 'package:project_app_1/models/transaction_model/transaction_model.dart';

class ScreenAddTransaction extends StatefulWidget {
   ScreenAddTransaction({super.key});

  static const routeName = 'Add-Transaction';

  @override
  State<ScreenAddTransaction> createState() => _ScreenAddTransactionState();
}

class _ScreenAddTransactionState extends State<ScreenAddTransaction> {

  DateTime? _selectedDate;
  CategoryType? _selectedCategoryType;
  CategoryModel? _selectedCategoryModel;

  String? _categoryID;

  @override
  void initState() {
    _selectedCategoryType = CategoryType.income;
    super.initState();
  }

  final _purposeController = TextEditingController();
  final _amountController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text('Add Transaction'),
      ),
      body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.only(
              left: 30,
              right: 30,
              top: 60
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                //=========== PURPOSE ========//
                TextFormField(
                  controller: _purposeController,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Purpose',
                  ),
                ),
                SizedBox(height: 10),

                // ============ AMOUNT ======== //
                TextFormField(
                  controller: _amountController ,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Amount'
                  ),
                ),
                SizedBox(height: 10,),


                // ============= DATE ============ //
                TextButton.icon(
                    onPressed: () async{
                      final _selectedDateTemp = await showDatePicker(
                          context: context,
                          initialDate: DateTime.now(),
                          firstDate: DateTime.now().subtract(Duration(days: 30)),
                          lastDate: DateTime.now()
                      );

                      if(_selectedDateTemp == null) {
                        return;
                      }else {
                        print(_selectedDateTemp.toString());
                        setState(() {
                          _selectedDate = _selectedDateTemp;
                        });
                      }
                      },
                    icon: Icon(Icons.calendar_month_outlined),
                    label: Text(_selectedDate == null ? 'Select date' : _selectedDate.toString())
                ),


                //============ CATEGORY =========//
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Row(
                      children: [
                        Radio(
                          value: CategoryType.income,
                          groupValue: _selectedCategoryType,
                          onChanged: (newValue) {
                            setState(() {
                              _selectedCategoryType = CategoryType.income;
                              _categoryID = null;
                            });

                          },
                        ),
                        Text('Income'),
                      ],
                    ),
                    Row(
                      children: [
                        Radio(
                          value: CategoryType.expanse,
                          groupValue: _selectedCategoryType,
                          onChanged: (newValue) {
                            setState(() {
                              _selectedCategoryType = CategoryType.expanse;
                              _categoryID = null;
                            });
                          },
                        ),
                        Text('Expanse'),
                      ],
                    ),
                  ],
                ),


              // ============= CATEGORY_TYPE ============== //
                DropdownButton<String>(
                  hint: Text('Select Category'),
                  value: _categoryID,
                  items:(_selectedCategoryType == CategoryType.income
                      ? CategoryDB().incomeCategoryListListeners
                      : CategoryDB().expanseCategoryListListeners)
                      .value
                      .map((e) {
                        return DropdownMenuItem(
                          value: e.id,
                          child: Text(e.name),
                          onTap: (){
                            _selectedCategoryModel = e;
                          },
                        );
                  }).toList(),
                  onChanged: (selectedValue) {
                    print(selectedValue);
                    setState(() {
                      _categoryID = selectedValue;
                    });
                    },
                ),


              //========== SUBMIT BUTTON =============//
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green[200]
                  ),
                    onPressed: (){
                    addTransaction();
                    },
                    child: Text('Submit')
                )
              ],
            ),
          )
      ),
    );
  }

  Future<void> addTransaction() async {
    final _purposeText = _purposeController.text;
    final _amountText = _amountController.text;
    if(_purposeText.isEmpty) {
      return;
    }
    if(_amountText.isEmpty){
      return;
    }

    if(_selectedCategoryModel == null ){
      return;
    }

    // if(_categoryID == null) {
    //   return;
    // }
    if(_selectedDate == null){
      return;
    }

    final _parsedAmount = double.tryParse(_amountText);
    if(_parsedAmount == null){
      return;
    }

    // _selectedDate
    // _selectedCategoryType
    // _categoryID

    final _model = TransactionModel(
      purpose: _purposeText,
      amount: _parsedAmount,
      date: _selectedDate!,
      type: _selectedCategoryType!,
      category: _selectedCategoryModel!,
    );

    await TransactionDb.instance.addTransaction(_model);
    Navigator.of(context).pop();
    TransactionDb.instance.refresh();
  }
}