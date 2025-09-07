// ignore_for_file: avoid_print, avoid_unnecessary_containers

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> myimages = [];

  @override
  void initState() {
    super.initState();
    loadApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Api Practice'),
        backgroundColor: Colors.deepOrange,
      ),
      body: myimages.isEmpty
          ? const Center(child: Text("No images loaded yet"))
          : GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
              itemCount: myimages.length,
              itemBuilder: (BuildContext context, int index) {
                return Card(
                  child: Image.network(myimages[index], fit: BoxFit.cover),
                );
              },
            ),
    );
  }

  /*Note:
  This is a free image api, Show loading image take few seconds and also some of the picture can't load in the screen
  */
  Future<void> loadApi() async {
    var url = Uri.parse('https://picsum.photos/v2/list?page=1&limit=20');
    var response = await http.get(url);

    print('Response status code: ${response.statusCode}');

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);

      setState(() {
        myimages = data.map<String>((item) => item['download_url']).toList();
      });

      print('Got ${myimages.length} images');
    } else {
      print('Failed to load images');
    }
  }
}
