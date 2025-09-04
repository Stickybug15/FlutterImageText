import 'package:flutter/material.dart';

/*
-The purpose of this syntax is to import the flutter material design library
-widgets, UI design (Google design system)

import - dart keywords to include external package that comes with flutter widgets

this is essentials for building Flutter apps with standard UI.
*/

void main(){
  runApp(const MyApp());
}
/*
-Entry point of the Flutter app
-void main() - main function, starting point of any dart program.
-runApp() - is a Flutter Function that initialize the app and attaches the root widget
(MyApp) to the screen.
 const MyApp() - creates an instance of the MyApp widget, marked const for compile-time optimization
 (immutable configuration)
*/


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override // indicate this method overrides StatelessWidget build
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hello Flutter',
      theme: ThemeData(
        primarySwatch: Colors.blue,
    ), //ThemeData
    home: const MyHomePage(),
    );//MaterialApp
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( // provides a standard page layout, AppBar, text etc
      appBar: AppBar(
        title: const Text('Ryan Pantua IT 303 Act_1'),
      ),//appBar
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [


            const Text(
              'Book',
            ),

            Image.asset('assets/kiteRunner.jpg',
              width: 350,
              height: 350,
            ),


            const SizedBox(height: 20),
            const Text(
              'Title: Kite Runner',
              style: TextStyle(fontSize: 30, color: Colors.blueAccent),
            ),
            const Text(
              'Sypnosis:',
              style: TextStyle(fontSize: 24, color: Colors.redAccent),
            ),
            const Text(
              "The Kite Runner by Khaled Hosseini is a coming-of-age story centered on the complex friendship between Amir,"
                  "a wealthy boy from Kabul, and Hassan, the son of his family's servant. Set against the backdrop of Afghanistan' "
                  "sturbulent history from the monarchy's fall to the rise of the Taliban, the story follows Amir's childhood betrayal of Hassan,"
                  "his ensuing guilt, and his eventual quest for redemption through a perilous return to his war-torn homeland. ",
              style: TextStyle(fontSize: 15, color: Colors.black),
              textAlign: TextAlign.center,
            ),
            ],
          ),
        )
      );
  }
}
/*
-defined as the root widget (main container) of the app
-Class MyApp extends StatelessWidget - MyApp is a custom class that extends StatelessWidget
-StatelessWidget - base class for widgets that do not hold mutable state
-const MyApp({super.key}); - constructor  super.key that passes an optional key to the base class
-key uniquely identify widgets tree
-const - ensures immutable constructor



-MaterialApp
-sets up app structure: navigation, themes, home screen
-title - visible in the task switcher
-theme - ThemeData(primarySwatch: Colors.blue) sets primary colour palette
-home: const MyHomePage() sets an initial screen
*/