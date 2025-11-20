import 'package:flutter/material.dart';
import 'package:my_project/providers/name_provider.dart';
import 'package:my_project/screens/sample_page.dart';
import 'package:provider/provider.dart';
import '../models/program.dart';
import '../providers/program_provider.dart';

class ProgramListScreen extends StatefulWidget {
  const ProgramListScreen({super.key});

  @override
  State<ProgramListScreen> createState() => _ProgramListScreenState();
}

class _ProgramListScreenState extends State<ProgramListScreen> {

  TextEditingController txtCode = TextEditingController();
  TextEditingController txtDescription = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<ProgramProvider>(context, listen: false).loadPrograms();
    });
  }

  void _showProgramDialog(BuildContext context, {Program? program}) {
    final provider = Provider.of<ProgramProvider>(context, listen: false);

    bool isEdit = program != null;

    txtCode.text = program?.code ?? "";
    txtDescription.text = program?.description ?? "";

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(isEdit ? "Edit Program" : "New Program"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: txtCode, decoration: InputDecoration(hintText: "Code")),
            TextField(controller: txtDescription, decoration: InputDecoration(hintText: "Description")),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            child: Text(isEdit ? "Save" : "Create"),
            onPressed: () async {
              if (isEdit) {
                await provider.updateProgram(
                  Program(
                    id: program.id,
                    code: txtCode.text,
                    description: txtDescription.text,
                  ),
                );
              } else {
                await provider.createProgram(
                  Program(
                    code: txtCode.text,
                    description: txtDescription.text,
                  ),
                );
              }
              Navigator.pop(context);
            },
          )
        ],
      ),
    );
  }

  void _deleteProgram(BuildContext context, int id) {
    final provider = Provider.of<ProgramProvider>(context, listen: false);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Delete Program"),
        content: Text("Are you sure you want to delete this program?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: Text("Cancel")),
          ElevatedButton(
            child: Text("Delete"),
            onPressed: () async {
              await provider.deleteProgram(id);
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<ProgramProvider>(context);
    final programs = provider.programs;

    return Scaffold(
      appBar: AppBar(title: Text(Provider.of<NameProvider>(context).screenName)),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: programs.length,
        itemBuilder: (context, index) {
          final program = programs[index];

          return ListTile(
            title: Text(program.code),
            subtitle: Text(program.description),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit, color: Colors.blue),
                  onPressed: () => _showProgramDialog(context, program: program),
                ),
                IconButton(
                  icon: const Icon(Icons.delete, color: Colors.red),
                  onPressed: () => _deleteProgram(context, program.id!),
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => SamplePage())
        ),//_showProgramDialog(context),
        child: const Icon(Icons.add),
      ),
    );
  }
}
