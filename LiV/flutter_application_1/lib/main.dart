import 'package:flutter/material.dart';

// استيراد الصفحات من مجلد pages
import 'pages/Listviewbuilder.dart';
import 'pages/Listview.dart';
import 'pages/DetailScreen.dart';
import 'pages/list.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Main Menu',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MainMenu(),
    );
  }
}

class MainMenu extends StatelessWidget {
  const MainMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Main Menu'),
        backgroundColor: Colors.blueGrey,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildNavigationButton(context, 'ListView Page', Colors.green, Icons.list, Listview()),
            _buildNavigationButton(
                context, 'ListView Builder', Colors.orange, Icons.view_list, Listviewbuilder()),
            _buildNavigationButton(
                context,
                'Detail Item 1',
                Colors.blue,
                Icons.details,
                DetailScreen(
                    item: list('Item 1', 'This is a description for item 1.', Icons.home))),
            _buildNavigationButton(
                context,
                'Detail Item 2',
                Colors.red,
                Icons.details,
                DetailScreen(
                    item: list('Item 2', 'This is a description for item 2.', Icons.star))),
            _buildNavigationButton(
                context,
                'Detail Item 3',
                Colors.purple,
                Icons.details,
                DetailScreen(
                    item: list('Item 3', 'This is a description for item 3.', Icons.settings))),
            _buildNavigationButton(
                context,
                'Detail Item 4',
                Colors.teal,
                Icons.details,
                DetailScreen(
                    item: list('Item 4', 'This is a description for item 4.', Icons.person))),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationButton(
      BuildContext context, String title, Color color, IconData icon, Widget page) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
      elevation: 5,
      child: InkWell(
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => page));
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 20),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Icon(icon, color: Colors.white, size: 30),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
