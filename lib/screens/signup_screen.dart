import 'package:flutter/material.dart';
class SignupScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("إنشاء حساب")),
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              CircleAvatar(radius: 50, child: Icon(Icons.camera_alt, size: 40)),
              SizedBox(height: 20),
              TextField(decoration: InputDecoration(labelText: "الاسم الكامل")),
              SizedBox(height: 15),
              TextField(decoration: InputDecoration(labelText: "البريد الإلكتروني")),
              SizedBox(height: 15),
              TextField(obscureText: true, decoration: InputDecoration(labelText: "كلمة المرور")),
              SizedBox(height: 25),
              ElevatedButton(onPressed: () => Navigator.pop(context), child: Text("إنشاء الحساب")),
            ],
          ),
        ),
      ),
    );
  }
}