import 'package:flutter/material.dart';
import 'package:shopping_app/home_screen.dart';
import 'stuff_provider.dart';
import 'package:provider/provider.dart';
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => StuffProvider(),
      child : MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Flutter Demo',
        theme: ThemeData(
          useMaterial3: true,
          textTheme: TextTheme(
            bodyLarge: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
            bodySmall: TextStyle(
              shadows: [BoxShadow(color: Colors.black,blurRadius: 10,spreadRadius: 1)],
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: Colors.white.withValues(alpha: 80),
            ),
            titleMedium: TextStyle(
              shadows: [BoxShadow(color: Colors.black,blurRadius: 10,spreadRadius: 1)],
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            )
          ),
          inputDecorationTheme: InputDecorationTheme(
            border: OutlineInputBorder(
                borderRadius: BorderRadius.only(topLeft: Radius.circular(25),bottomLeft: Radius.circular(25)),
                borderSide: BorderSide(color: Colors.grey,)),
            hintStyle: TextStyle(color: Colors.grey,fontWeight: FontWeight.normal),
            prefixIconColor: Colors.grey
          )
          ,appBarTheme: AppBarTheme(
            titleTextStyle: TextStyle(fontFamily: "Nexa",fontSize: 30),
          backgroundColor: Color.fromRGBO(255, 181,22, 1)
        ),
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: MyHomePage(title: 'Home'),
      ),
    );
  }
}


