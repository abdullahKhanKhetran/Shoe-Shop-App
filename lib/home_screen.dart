import 'package:flutter/material.dart';
import 'home_body.dart';
import 'favourites_screen.dart';
import 'cart_screen.dart';
import 'global_variables.dart';
class MyHomePage extends StatefulWidget {

  const MyHomePage({super.key, required this.title});


  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Widget> bodies = [
    HomeBody(),
    Favourites(),
    Cart()
  ];

  int selectedScreenIndex = 0;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      bottomNavigationBar:
      BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            label: "home",
            icon: Icon(Icons.home)),
          BottomNavigationBarItem(
            label: "favourites",
            icon: Icon(Icons.favorite)),
          BottomNavigationBarItem(
            label: "cart",
              icon:  Icon(Icons.shopping_cart))
        ],
        currentIndex: selectedScreenIndex,
        selectedItemColor: Colors.amber[800],
        onTap: (index) {
          setState(() {
            selectedScreenIndex = index;
          });
        },
      ),
      body: bodies[selectedScreenIndex], // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
