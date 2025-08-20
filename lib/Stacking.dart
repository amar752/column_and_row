import 'package:flutter/material.dart';

class Stacking extends StatelessWidget {
  const Stacking({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        centerTitle: true,
        title: Text("Stack", style: TextStyle(color: Colors.white)),
      ),
      body: Center(
        child: SizedBox(
          height: 200,
          width: 200,
          child: Stack(
            children: [
              Center(
                child: Container(color: Colors.amber, height: 200, width: 200),
              ),
              Center(
                child: Container(color: Colors.blue, height: 150, width: 150),
              ),
              Align(
                alignment: Alignment.bottomLeft,
                child: Container(color: Colors.red, height: 20, width: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
