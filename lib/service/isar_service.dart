

import 'package:isar_community/isar.dart';
import 'package:isarwithtodo/model/todo_model.dart';
import 'package:path_provider/path_provider.dart';

late Isar isar;
class IsarService {
 static Future<void> openDB() async {
  final directory = await getApplicationDocumentsDirectory();
  isar = await Isar.open(
    [TodoSchema],
    directory: directory.path,
  );
 }
}