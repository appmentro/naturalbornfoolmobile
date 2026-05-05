import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../common_functions/common_imports.dart';

Widget NMText(String text,
    {Color? color,
    double? fontSize,
    FontWeight? fontWeight = FontWeightManager.medium,
    TextAlign? textAlign,
    int? maxLines,
    TextOverflow? overflow,
    double? latterSpacing,
    double? wordSpacing,
    Color? decorationColor,
    TextDecoration? decoration}) {
  return Text(
    text,
    maxLines: maxLines,
    overflow: overflow,
    textAlign: textAlign,
    style: GoogleFonts.poppins(
        decoration: decoration,
        decorationColor: decorationColor,
        fontSize: fontSize?.sp ?? MyFonts.size14.sp,
        letterSpacing: latterSpacing ?? 0.5,
        fontWeight: fontWeight,
        color: color ?? Colors.white,
        wordSpacing: wordSpacing),
  );
}
