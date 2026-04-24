import 'package:flutter/material.dart';
import 'package:isarwithtodo/pages/home.dart';
import 'package:isarwithtodo/provider/todo_provier.dart';
import 'package:isarwithtodo/service/isar_service.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await IsarService.openDB();
  runApp(
    ChangeNotifierProvider(
      create: (_) => TodoService(isar),
      child: const MyApp(),
      ),
    
  );
  
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home : Home(),
    );
  }
}