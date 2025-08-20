import 'package:flutter/material.dart';

class OptionsSample extends StatelessWidget {
  const OptionsSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: Colors.orange),
      backgroundColor: Colors.brown,
      body: SafeArea(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              height: 200,
              width: 200,
              decoration: BoxDecoration(
                gradient: RadialGradient(
                  colors: [Colors.deepPurpleAccent, Colors.blue, Colors.green],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(width: 5),
              ),
              alignment: Alignment.center,
              child: Text(
                "WELCOME",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.pink,
                ),
              ),
            ),

            Container(
              height: 200,
              width: 190,
              decoration: BoxDecoration(
                boxShadow: [BoxShadow(offset: Offset(10, 10))],
                gradient: RadialGradient(
                  colors: [Colors.orange, Colors.red, Colors.pink],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border(
                  bottom: BorderSide(
                    width: 7,
                    color: const Color.fromARGB(31, 7, 37, 212),
                  ),
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                "HELLO",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
