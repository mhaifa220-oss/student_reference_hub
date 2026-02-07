import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../constants/app_strings.dart';
import 'signup_screen.dart';
import 'main_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final p = context.watch<AppProvider>();
    final isAr = p.isArabic;
    final formKey = GlobalKey<FormState>(); // مفتاح التحقق من النموذج
    final emailController = TextEditingController();
    final passController = TextEditingController();

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(AppStrings.login(isAr),
                  style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
              const SizedBox(height: 30),

              // حقل البريد مع التحقق
              TextFormField(
                controller: emailController,
                decoration: InputDecoration(
                    labelText: AppStrings.email(isAr),
                    border: const OutlineInputBorder()
                ),
                validator: (value) {
                  if (value == null || !value.contains('@')) {
                    return AppStrings.emailError(isAr);
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // حقل كلمة السر مع التحقق
              TextFormField(
                controller: passController,
                obscureText: true,
                decoration: InputDecoration(
                    labelText: AppStrings.password(isAr),
                    border: const OutlineInputBorder()
                ),
                validator: (value) {
                  if (value == null || value.length < 6) {
                    return AppStrings.passError(isAr);
                  }
                  return null;
                },
              ),
              const SizedBox(height: 25),

              ElevatedButton(
                onPressed: () {
                  if (formKey.currentState!.validate()) {
                    // إذا كان التحقق ناجحاً
                    Navigator.pushReplacement(
                        context, MaterialPageRoute(builder: (_) => const MainScreen()));
                  }
                },
                style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                child: Text(AppStrings.loginBtn(isAr)),
              ),

              TextButton(
                onPressed: () => Navigator.push(
                    context, MaterialPageRoute(builder: (_) =>  SignupScreen())),
                child: Text(AppStrings.noAccount(isAr)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}