import 'package:flutter/material.dart';

class Listviewscreen extends StatelessWidget {
  const Listviewscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("List view")),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) => Container(
          color: Colors.red,
          margin: EdgeInsets.all(20),
          height: 200,
          child: Center(child: Text("Index")),
        ),
      ),
    );
  }
}
