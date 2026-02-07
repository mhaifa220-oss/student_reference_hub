import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // نستخدم watch لتحديث الواجهة فور النقر على السويتش
    final provider = context.watch<AppProvider>();
    final isAr = provider.isArabic;

    return Directionality(
      textDirection: isAr ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: Text(isAr ? "الإعدادات" : "Settings"),
          centerTitle: true,
        ),
        body: ListView(
          padding: const EdgeInsets.all(10),
          children: [
            // تبديل الوضع الليلي
            SwitchListTile(
              secondary: Icon(provider.isDark ? Icons.dark_mode : Icons.light_mode),
              title: Text(isAr ? "الوضع الليلي" : "Dark Mode"),
              value: provider.isDark,
              onChanged: (value) => provider.toggleTheme(),
            ),

            const Divider(),

            // تبديل اللغة
            ListTile(
              leading: const Icon(Icons.language),
              title: Text(isAr ? "اللغة" : "Language"),
              trailing: Text(isAr ? "العربية" : "English"),
              onTap: () => provider.toggleLanguage(), // يغير اللغة عند الضغط
            ),
          ],
        ),
      ),
    );
  }
}