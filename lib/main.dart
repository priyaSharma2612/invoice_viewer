import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:invoice_viewer/consts/const_colors.dart';
import 'package:invoice_viewer/screens/homescreen.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:google_fonts/google_fonts.dart';

import 'models/invoice_model.dart';
import 'data/mock_data.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      builder: (context, child) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Invoice App',
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: ConstColors.bgColor,
          textTheme: ThemeData().textTheme.apply(
            fontFamily: GoogleFonts.poppins().fontFamily,
          ),
        ),
        home: const Homescreen(),
      ),

      designSize: const Size(360, 690),
    );
  }
}
