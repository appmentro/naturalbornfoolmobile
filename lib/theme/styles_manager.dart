import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:naturalbornfoolmobile/constants/colors/app_colors.dart';
import 'font_manager.dart';

TextStyle _getTextStyle(
  double fontSize,
  FontWeight fontWeight,
  Color color,
) {
  return GoogleFonts.workSans(
    color: color,
    fontSize: fontSize.sp,
    fontWeight: fontWeight,
  );
}

// regular style
TextStyle getRegularStyle({
  double fontSize = 16,
  Color color = NAppColors.text1Color,
}) {
  return _getTextStyle(fontSize.sp, FontWeightManager.regular, color);
}

TextStyle getRegularUnderlineStyle({
  double fontSize = 16,
  Color color = NAppColors.text1Color,
}) {
  return GoogleFonts.workSans(
      color: color,
      fontSize: fontSize.sp,
      fontWeight: FontWeightManager.regular,
      decoration: TextDecoration.underline,
      decorationColor: color);
}

TextStyle getRobotoRegularUnderlineStyle({
  double fontSize = 16,
  Color color = NAppColors.text1Color,
}) {
  return GoogleFonts.workSans(
      color: color,
      fontSize: fontSize.sp,
      fontWeight: FontWeightManager.regular,
      decoration: TextDecoration.underline,
      decorationColor: color);
}

// medium style
TextStyle getMediumStyle(
    {double fontSize = 16, Color color = NAppColors.text1Color, fontWeight = FontWeight.w600}) {
  return _getTextStyle(
    fontSize.sp,
    FontWeightManager.medium,
    color,
  );
}

// medium style
TextStyle getLightStyle({
  double fontSize = 14,
  Color color = NAppColors.text1Color,
}) {
  return _getTextStyle(fontSize.sp, FontWeightManager.light, color);
}

// bold style
TextStyle getBoldStyle({
  double fontSize = 14,
  Color color = NAppColors.text1Color,
}) {
  return _getTextStyle(fontSize.sp, FontWeightManager.bold, color);
}

// semibold style
TextStyle getSemiBoldStyle({
  double fontSize = 14,
  Color color = NAppColors.text1Color,
}) {
  return _getTextStyle(fontSize.sp, FontWeightManager.semiBold, color);
}

TextStyle _getPoppinsTextStyle(
  double fontSize,
  FontWeight fontWeight,
  Color color,
) {
  return GoogleFonts.poppins(
    color: color,
    fontSize: fontSize.sp,
    fontWeight: fontWeight,
  );
}

// regular style
TextStyle getPoppinsRegularStyle({
  double fontSize = 16,
  Color color = NAppColors.text1Color,
}) {
  return _getPoppinsTextStyle(fontSize.sp, FontWeightManager.regular, color);
}

// medium style
TextStyle getRobotoMediumStyle({
  double fontSize = 16,
  Color color = NAppColors.text1Color,
}) {
  return _getPoppinsTextStyle(fontSize.sp, FontWeightManager.medium, color);
}

// medium style
TextStyle getRobotoLightStyle({
  double fontSize = 14,
  Color color = NAppColors.text1Color,
}) {
  return _getPoppinsTextStyle(fontSize.sp, FontWeightManager.light, color);
}

// bold style
TextStyle getRobotoBoldStyle({
  double fontSize = 14,
  Color color = NAppColors.text1Color,
}) {
  return _getPoppinsTextStyle(fontSize.sp, FontWeightManager.bold, color);
}

// semibold style
TextStyle getRobotoSemiBoldStyle({
  double fontSize = 14,
  Color color = NAppColors.text1Color,
}) {
  return _getPoppinsTextStyle(fontSize.sp, FontWeightManager.semiBold, color);
}
