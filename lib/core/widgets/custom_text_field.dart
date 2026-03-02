import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../styles/app_colors.dart';

class CustomTextfield extends StatelessWidget {
  final String? hintText;
  final Widget? suffixIcon;
  final double? width;
  final double? height;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final Function(String)? onFieldSubmitted;
  const CustomTextfield({
    super.key,
    this.hintText,
    this.suffixIcon,
    this.width,
    this.height,
    this.controller,
    this.validator,
    this.onFieldSubmitted,
  });
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 327.w,
      height: height ?? 42.h,
      child: TextFormField(
        onFieldSubmitted: onFieldSubmitted,
        controller: controller,
        validator: validator,
        cursorColor: AppColors.black,
        autofocus: false,
        decoration: InputDecoration(
          hintText: hintText ?? "",
          hintStyle: TextStyle(
            fontSize: 14.sp,
            color: Color(0xff67686D),
            fontWeight: .w500,
          ),
          contentPadding: EdgeInsets.symmetric(
            horizontal: 24.w,
            vertical: 12.h,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide(color: Color(0xff3A3F47), width: 1),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide(color: Color(0xff3A3F47), width: 1),
          ),
          filled: true,
          fillColor: Color(0xff3A3F47),
          suffixIcon: suffixIcon,
        ),
      ),
    );
  }
}
