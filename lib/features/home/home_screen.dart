import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:movie_app/core/styles/app_colors.dart';
import 'package:movie_app/core/styles/app_text_styles.dart';
import 'package:movie_app/core/widgets/custom_text_field.dart';
import 'package:movie_app/core/widgets/spacing_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        titleSpacing: 30.w,
        title: Text(
          "What do you want to watch?",
          style: AppTextStyles.titleStyle,
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              HeightSpace(24.h),
              CustomTextfield(
                hintText: "Search",
                suffixIcon: Icon(Icons.search, color: AppColors.grey),
              ),
              SizedBox(height: 250.h,
              
                             
              )
            ],
          ),
        ),
      ),
    );
  }
}
