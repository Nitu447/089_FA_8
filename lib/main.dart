import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const DigitalIDCard(),
    );
  }
}

class DigitalIDCard extends StatelessWidget {
  const DigitalIDCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: const Text(
          'Digital ID Card',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: Card(
          margin: const EdgeInsets.all(20),
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(
                    'https://cdn-icons-png.flaticon.com/512/4140/4140047.png',
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  'Nafisa Razzaque Nitu',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 5),
                const Text(
                  'Batch: 61, Department of CSE',
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const Divider(height: 30, thickness: 1),
                const ListTile(
                  leading: Icon(Icons.perm_identity),
                  title: Text('ID: 0182310012101089'),
                ),
                const ListTile(
                  leading: Icon(Icons.email),
                  title: Text('Email: nitu@gmail.com'),
                ),
                const ListTile(
                  leading: Icon(Icons.phone),
                  title: Text('Phone: +8801XXXXXXXXX'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
