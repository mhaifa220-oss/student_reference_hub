import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
class AddReferenceScreen extends StatelessWidget {
  final t = TextEditingController();
  final a = TextEditingController();
  final l = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("إضافة مرجع جديد")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(children: [
          TextField(controller: t, decoration: InputDecoration(labelText: "اسم المرجع/الكتاب")),
          TextField(controller: a, decoration: InputDecoration(labelText: "اسم الدكتور/المؤلف")),
          TextField(controller: l, decoration: InputDecoration(labelText: "الرابط أو الملاحظات")),
          SizedBox(height: 30),
          ElevatedButton(
            onPressed: () {
              if(t.text.isNotEmpty) {
                Provider.of<AppProvider>(context, listen: false)
                    .addReference(t.text, a.text, l.text);
                Navigator.pop(context);
              }
            },
            child: Text("حفظ المرجع", style: TextStyle(fontSize: 18)),
            style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50)),
          )
        ]),
      ),
    );
  }
}