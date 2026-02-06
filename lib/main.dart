import 'package:api_flutter/products/Product_api/Productmodel.dart';
import 'package:api_flutter/products/Product_api/product_design.dart';
import 'package:api_flutter/todo_api/todo_api.dart';
import 'package:api_flutter/view/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Demo Products',

      theme: ThemeData(textTheme: GoogleFonts.aBeeZeeTextTheme()),

      home: ProductDesign(),
    );
  }
}
