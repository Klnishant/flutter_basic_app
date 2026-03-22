
// Basic Flutter App
// import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({Key? key}) : super(key: key);

// @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       title: "MyApp",
//       home: MyWidget(),
//       debugShowCheckedModeBanner: false,
//       theme: ThemeData(
//         primarySwatch: Colors.blue
//       ),
//     );
//   }
// }

// class MyWidget extends StatelessWidget{
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(
//           title: Text("My App", style: TextStyle(
//             color: Colors.black,
//             fontWeight: FontWeight.bold,
//             fontSize: 25
//           ),),
//           centerTitle: true,
//         ),
//         body: Padding(
//           padding: const EdgeInsets.all(20),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             crossAxisAlignment: CrossAxisAlignment.center,
//             children: [
//               Card(
//                 elevation: 10,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(20)
//                 ),
//                 shadowColor: Colors.blueAccent.withOpacity(0.3),
//                 child: Padding(
//                   padding: const EdgeInsets.all(24),
//                   child: Column(
//                     children: [
//                       const Text("Hello World welcome to Flutter", style: TextStyle(
//                         color: Colors.black,
//                         fontSize: 28,
//                         fontWeight: FontWeight.bold,
//                         ),
//                         textAlign: TextAlign.center,
//                         ),
//                         SizedBox(height: 20,),
//                         Image(image: AssetImage('assets/AI.jpg')),
//                         SizedBox(height: 20,),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             ElevatedButton(onPressed: (){}, child: Text("Like",
//                             style: TextStyle(
//                               color: Colors.white
//                             ),
//                             ),
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.blueAccent,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 20,
//                                 vertical: 10,
//                             ) ,
//                             )
//                             ),
//                             ElevatedButton(onPressed: (){}, child: Text("Subscribe",
//                             style: TextStyle(
//                               color: Colors.white
//                             ),
//                             ),
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.redAccent,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(10),
//                               ),
//                               padding: const EdgeInsets.symmetric(
//                                 horizontal: 20,
//                                 vertical: 10,
//                             ) ,
//                             )
//                             ),
//                           ],
//                         )
//                     ],
//                   ),
//                 ),
//               )
//             ],
//           ),
//         ),
//       );
//   }
// }

// Counter App

// import 'package:flutter/material.dart';

// void main() {
//   runApp(MyApp());
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return const MaterialApp(
//       home: CounterScreen(),
//       debugShowCheckedModeBanner: false,
//     );
//   }
// }

// class CounterScreen extends StatefulWidget {
//   const CounterScreen({super.key});

//   @override
//   State<CounterScreen> createState() => _CounterScreenState();
// }

// class _CounterScreenState extends State<CounterScreen> {
//   int _counter = 0;

//   void _incrementCounter() {
//     setState(() {
//       _counter++;
//     });
//   }

//   void _decrementCounter() {
//     setState(() {
//       _counter--;
//     });
//   }
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Counter App"),
//         centerTitle: true,
//         backgroundColor: Colors.deepPurple,

//       ),
//       body: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Text("Your Current Count",
//             style: TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.bold,
//               color: Colors.grey[700],
//             ),
//             ),
//             SizedBox(height: 20,),
//             Text('${_counter}',
//             style: TextStyle(
//               fontSize: 80,
//               fontWeight: FontWeight.bold,
//               color: Colors.deepPurple,
//             ),
//             ),
//             SizedBox(height:20),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 ElevatedButton(
//                   onPressed: _decrementCounter,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.deepPurple[100],
//                     padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   child: Icon(Icons.remove, size: 30, color: Colors.deepPurple,),
//                 ),
//                 SizedBox(width: 20,),
//                 ElevatedButton(
//                   onPressed: _incrementCounter,
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.deepPurple,
//                     padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   child: Icon(Icons.add, size: 30, color: Colors.white,),
//                 ),
//               ],
//             )
//           ],
//         ),
//       ),
//     );
//   }
// }

// Navigation

import 'package:flutter/material.dart';
import 'package:my_app/second_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/second': (context) => const SecondScreen(),
      },
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Home Screen"),
            const SizedBox(height: 20,),
            ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/second');
              },
              child: const Text("Go to Second Screen"),
            ),
          ],
        ),
      ),
    );
  }
}