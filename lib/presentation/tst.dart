import 'package:flutter/material.dart';

class PageViewExample extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("PageView Example"),
      ),
      body: PageView(
        children: [
          Container(color: Colors.red, child: Center(child: Text("Page 1", style: TextStyle(fontSize: 32)))),
          Container(color: Colors.green, child: Center(child: Text("Page 2", style: TextStyle(fontSize: 32)))),
          Container(color: Colors.blue, child: Center(child: Text("Page 3", style: TextStyle(fontSize: 32)))),
        ],
      ),
    );
  }
}
