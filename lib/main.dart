import 'package:flutter/material.dart';
import 'package:flutter_scroll_project/pages/first_page/firstPage.dart';

import 'package:flutter_scroll_project/pages/second_page/secondPage.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // home: Secondpage()
      home: FirstPage(),
    );
  }
}

          
          
          
          
 