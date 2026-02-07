import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../models/reference_model.dart';
import 'add_reference_screen.dart';
import 'reference_details_screen.dart';
class ReferenceScreen extends StatelessWidget {
  const ReferenceScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final p = Provider.of<AppProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text("المراجع الدراسية")),
      body: ListView.builder(
        itemCount: p.refs.length,
        itemBuilder: (context, i) {
          final reference = p.refs[i];
          return ListTile(
            leading: const Icon(Icons.menu_book, color: Colors.red),
            title: Text(reference.title),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ReferenceDetails(ref: reference),
                ),
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => AddReferenceScreen())
        ),
        child: const Icon(Icons.add),
      ),
    );
  }
}