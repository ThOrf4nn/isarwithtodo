import 'package:flutter/material.dart';
import 'package:isarwithtodo/provider/todo_provier.dart';
import 'package:isarwithtodo/widget/delete_dialog.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  @override
  void initState(){
    super.initState();
    _checkFirstime();
    context.read<TodoService>().loadTodo();
  }
  Future<void> _checkFirstime() async {
    final pre = await SharedPreferences.getInstance();
    final isFirstTime  = pre.getBool('first_time') ?? true ;

    if (isFirstTime){
      WidgetsBinding.instance.addPostFrameCallback((_){
        _showDialog();
      });
      await pre.setBool('first_time', false);
    }
  }
  void _showDialog(){
    showDialog(context: context, builder: (BuildContext context){
      return Dialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('Welcome'),
            ],
          ),
        ),
      );      
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<TodoService>();
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        elevation: 0,
        backgroundColor: Colors.lightBlueAccent,
        shape: CircleBorder(),
        onPressed: () {
            final controller = TextEditingController();
          showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) {
          return AnimatedPadding(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(
            top: Radius.circular(20),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // drag 
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const Text(
                "Add Todo",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              TextField(
                autofocus: true,
                controller: controller,
                decoration: InputDecoration(
                  hintText: "Enter your task...",
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
               ),
              ),

              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    final text = controller.text.trim();
                    if (text.isEmpty) return;
                    context.read<TodoService>().addTodo(text);
                    Navigator.pop(context);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text("Add", style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  },
);},
        
        child: const Icon(Icons.add , color: Colors.white,),
      ),
      appBar: AppBar(
        centerTitle: false,
        title: const Text('Todo', style: TextStyle(color : Colors.white),),
        backgroundColor: Colors.lightBlueAccent,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              onPressed: () => context.read<TodoService>().deleteCompleted(),
              icon: const Icon(Icons.delete, color: Colors.white),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Center(
          child: provider.todos.isEmpty ? Text('No task,  You better do something. ') : 
          ListView.builder(
            itemCount: provider.todos.length,
            itemBuilder: (ctx, index) {
              final pro = provider.todos[index];
              return Dismissible(
                confirmDismiss: (direction) async{
                  await showDialog(context: context, builder: (BuildContext context) =>  DeleteDialog(onConfirm: (){
                    context.read<TodoService>().deleteCompleted();
                    ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                    content: const Text('Deleted'),
                    duration: const Duration(seconds: 1),
                    behavior: SnackBarBehavior.floating,
                    ),
                  );
                  },));
                },
                key: ValueKey(pro),
                child: Card(
                  color: Color(0xFF90D5FF), 
                  elevation: 0,
                  child: ListTile(
                    title: Text(pro.title.toUpperCase(), 
                    style: TextStyle(
                      decoration: pro.isDone ? TextDecoration.lineThrough : null ,
                    ),
                    ), 
                    trailing: Checkbox(
                    activeColor: Colors.lightBlueAccent,
                    value: pro.isDone, 
                    onChanged: (_) {
                      context.read<TodoService>().toggle(pro);
                    }
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  
  }
}