import 'package:flutter/material.dart';

class Imagesample extends StatelessWidget {
  const Imagesample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Column(
        children: [
          Text("First Image"),
          Image(
            image: AssetImage("assests/images/whatsapp_image.jpeg"),
            height: 200,
            width: 200,
          ),
          ListTile(
            leading: Icon(Icons.face),
            title: Text("hello"),
            subtitle: Text("Hi"),
            trailing: Icon(Icons.import_contacts),
          ),
        ],
      ),
    );
  }
}
