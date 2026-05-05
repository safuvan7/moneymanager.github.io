import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:intl/intl.dart';
import 'package:project_app_1/db/category/category_db.dart';
import 'package:project_app_1/db/transaction/transaction_db.dart';
import 'package:project_app_1/models/category_model/category_model.dart';
import 'package:project_app_1/models/transaction_model/transaction_model.dart';

class ScreenTransactions extends StatelessWidget {
  const ScreenTransactions({super.key});

  @override
  Widget build(BuildContext context) {
    TransactionDb.instance.refresh();
    CategoryDB.instance.refreshUI();
    return ValueListenableBuilder(
      valueListenable: TransactionDb.instance.transactionListNotifier,
      builder: (BuildContext ctx,List<TransactionModel> newList,Widget? _) {
        return ListView.separated(
          padding: EdgeInsets.all(10),
            itemBuilder: (ctx,index){
            final _value = newList[index];
              return Slidable(
                 key: Key(_value.id!),
                startActionPane: ActionPane(
                    motion: ScrollMotion(),
                    children: [
                      SlidableAction(
                        onPressed: (ctx){
                          TransactionDb.instance.deleteTransaction(_value.id!);
                        },
                        icon: Icons.delete,
                        label: 'Delete',
                      ),
                    ]),
                child: Card(
                  child: ListTile(
                    leading: CircleAvatar(
                        radius: 50,
                        child: Text(
                          parseDate(_value.date),
                          textAlign: TextAlign.center,
                        ),
                        backgroundColor: _value.type == CategoryType.income
                            ? Colors.green
                            : Colors.red,
                    ),
                    title: Text('RS ${_value.amount}'),
                    subtitle: Text(_value.category.name),
                  ),
                ),
              );
            },
            separatorBuilder: (ctx,index){
              return SizedBox(height: 10);
            },
            itemCount: newList.length
        );
      }
    );
  }

  String parseDate(DateTime date) {
    final _date = DateFormat.MMMd().format(date);
    final _splitedDate = _date.split(' ');
    return '${_splitedDate.last}\n${_splitedDate.first}';
    // return '${date.day}\n${date.month}';
  }
}
