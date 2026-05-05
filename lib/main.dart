import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:project_app_1/models/category_model/category_model.dart';
import 'package:project_app_1/models/transaction_model/transaction_model.dart';
import 'package:project_app_1/screen/Home/screen_home.dart';
import 'package:project_app_1/screen/Transaction/add_transaction/screen_add_transaction.dart';



Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();

  if(!Hive.isAdapterRegistered(CategoryTypeAdapter().typeId)) {
    Hive.registerAdapter(CategoryTypeAdapter());
  }

  if(!Hive.isAdapterRegistered(CategoryModelAdapter().typeId)){
    Hive.registerAdapter(CategoryModelAdapter());
  }

  if(!Hive.isAdapterRegistered(TransactionModelAdapter().typeId)){
    Hive.registerAdapter(TransactionModelAdapter());
  }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});



  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Flutter Demo",
      theme: ThemeData(
        primaryColor: Colors.purple
      ),
      home:ScreenHome(),
      debugShowCheckedModeBanner: false,
      routes:{
        ScreenAddTransaction.routeName: (ctx) => ScreenAddTransaction(),
      },
    );
  }
}

