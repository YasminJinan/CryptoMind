import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:yourcryptomind/core/bindings/app_binding.dart';
import 'package:yourcryptomind/core/routes/app_pages.dart';
import 'package:yourcryptomind/core/utils/theme.dart';
import 'package:get_storage/get_storage.dart';
import 'package:get/get.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Load .env
  await dotenv.load(fileName: '.env');

  //etStorage sebelum dipakai
  await GetStorage.init();

  runApp(const TribunApp());
}

class TribunApp extends StatelessWidget {
  const TribunApp({super.key});

  @override
  Widget build(BuildContext context) {
    
    return GetMaterialApp(
      transitionDuration: const Duration(milliseconds: 300),
      title: 'Tribun App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: AppColors.background,
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
          ),
        ),
      ),
      initialRoute: AppPages.INITIAL,
      getPages: AppPages.routes,
      initialBinding: AppBindings(),
      debugShowCheckedModeBanner: false,
    );
  }
}