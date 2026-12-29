import 'package:gearshare/theme/app_color.dart';
import 'package:material_ui/material_ui.dart';

ThemeData getApplicationThemeData() {
  return ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColor.navy,
      brightness: Brightness.dark,
      primary: AppColor.amber,
    ),
    scaffoldBackgroundColor: AppColor.navy,
    fontFamily: 'Poppins',
    appBarTheme: const AppBarThemeData(
      backgroundColor: AppColor.navy,
      foregroundColor: Colors.white,
      centerTitle: true,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.amber,
        foregroundColor: AppColor.navy,
        shape: const StadiumBorder(),
      ),
    ),
  );
}