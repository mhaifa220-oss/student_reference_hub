import 'package:flutter/material.dart';
import '../models/reference_model.dart';
class ReferenceDetails extends StatelessWidget {
  final ReferenceModel ref;
  const ReferenceDetails({super.key, required this.ref});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(ref.title)),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("العنوان: ${ref.title}", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("المؤلف: ${ref.author}", style: const TextStyle(fontSize: 18)),
            const Divider(),
            const Text("الرابط أو الملاحظات:", style: TextStyle(fontWeight: FontWeight.bold)),
            Text(ref.link, style: const TextStyle(color: Colors.blue)),
          ],
        ),
      ),
    );
  }
}