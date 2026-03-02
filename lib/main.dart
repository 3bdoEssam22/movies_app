import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/networking/dio_helper.dart';
import 'package:movie_app/core/routing/router_generation_config.dart';
import 'package:movie_app/core/styles/app_colors.dart';

void main() {
  // api
  // icon
  // splash screen
  // text form field
  // image card
  // carousl slider
  // bottom nav bar
  // bloc
  WidgetsFlutterBinding.ensureInitialized();
  DioHelper.initDio();

  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  MyApp({super.key});

  final _router = RouterGenerationConfig.createRouter();

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: false,
      builder: (context, child) {
        return MaterialApp.router(
          title: "Movies App",
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            scaffoldBackgroundColor: AppColors.primaryColor,
            colorScheme: ColorScheme.dark(
              surface: AppColors.primaryColor,
              primary: AppColors.blue,
            ),
            appBarTheme: AppBarTheme(
              backgroundColor: AppColors.primaryColor,
              elevation: 0,
            ),
          ),
          routerConfig: _router,
        );
      },
    );
  }
}
