import 'package:flutter/material.dart';
import '../widgets/animated_box.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int index = 0;

  void changeContainer() {
    setState(() {
      index++;

      if (index > 3) {
        index = 0;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 197, 221, 248),

      appBar: AppBar(
        title: const Text("Animated Container"),
        centerTitle: true,
      ),

      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            AnimatedBox(index: index),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: changeContainer,
              child: const Text("Change"),
            ),

          ],
        ),
      ),
    );
  }
}