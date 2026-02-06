import 'package:api_flutter/todo_api/todo_api_services.dart';
import 'package:api_flutter/todo_api/todo_model.dart';
import 'package:flutter/material.dart';

class TodoApi extends StatefulWidget {
  const TodoApi({super.key});

  @override
  State<TodoApi> createState() => _TodoApiState();
}

class _TodoApiState extends State<TodoApi> {
  List<Todo> todos = [];
  bool isLoad = false;

  void loadTodo() async {
    try {
      setState(() {
        isLoad = true;
      });

      final data = await ApiTodoServices().fetchTodo(context);

      setState(() {
        todos = data;
      });
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Error fetching quotes: $e')));
    } finally {
      setState(() {
        isLoad = false;
      });
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    loadTodo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Todo list"),
        backgroundColor: Color(0xFFFF00FA),
      ),
      body: isLoad
          ? Center(child: CircularProgressIndicator())
          : todos.isEmpty
          ? Center(child: Text("no todo here..!"))
          : ListView.builder(
              itemCount: todos.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(todos[index].todo ?? 'No todo'),
                  leading: Checkbox(
                    value: todos[index].completed,
                    onChanged: (val) {
                      setState(() {
                        todos[index].completed = !todos[index].completed!;
                      });
                    },
                  ),
                );
              },
            ),
    );
  }
}
