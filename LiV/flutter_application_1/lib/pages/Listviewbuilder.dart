import 'package:flutter/material.dart';
import 'DetailScreen.dart';
import 'list.dart';

class Listviewbuilder extends StatelessWidget {
  Listviewbuilder({super.key});

  final List<list> lists = [
    list('Item 1', 'This is a description for item 1.', Icons.home),
    list('Item 2', 'This is a description for item 2.', Icons.star),
    list('Item 3', 'This is a description for item 3.', Icons.settings),
    list('Item 4', 'This is a description for item 4.', Icons.person),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Drawer & ListView.builder'),
        backgroundColor: Colors.blueGrey,
        actions: [
          PopupMenuButton(
            itemBuilder: (context) => [
              const PopupMenuItem(child: Text('Help')),
            ],
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: const [
            DrawerHeader(child: Center(child: Text('القائمة الجانبية'))),
            ListTile(
              leading: Icon(Icons.home),
              title: Text('Page Home'),
              subtitle: Text('This is the page home'),
            ),
            ListTile(
              leading: Icon(Icons.settings),
              title: Text('Page Settings'),
              subtitle: Text('This is the page settings'),
            ),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: lists.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(lists[index].icon),
            title: Text(lists[index].title),
            subtitle: Text(lists[index].subtitle),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => DetailScreen(item: lists[index])),
              );
            },
          );
        },
      ),
    );
  }
}
