import 'package:flutter/material.dart';

class ContainerSample extends StatelessWidget {
  const ContainerSample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: const Color.fromARGB(255, 107, 6, 165)),
      body: Container(
        margin: EdgeInsets.all(30),
        padding: EdgeInsets.all(30),

        decoration: BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.cover,
            image: NetworkImage(
              "https://images.pexels.com/photos/4618217/pexels-photo-4618217.jpeg",
            ),
          ),
          boxShadow: [
            BoxShadow(offset: Offset(10, 10), blurRadius: 10, spreadRadius: 10),
          ],
          gradient: LinearGradient(
            colors: [
              Colors.amber,
              Colors.deepOrangeAccent,
              Colors.deepPurple,
              Colors.pink,
            ],
          ),
        ),
        alignment: Alignment.topLeft,
        child: Text(
          "Hello",
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ),
    );
  }
}
