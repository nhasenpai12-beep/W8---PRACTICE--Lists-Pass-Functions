import 'package:flutter/material.dart';

List<String> colors = ["red", "blue", "green"];

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(10),
          child: ListView(
            children: [
              Label("Method 1: Loop in Array", bold: true),
              // Method 1: Direct for loop in array
              for (var color in colors)
                Label(color),
              
              SizedBox(height: 20),
              Label("Method 2: Map", bold: true),
              // Method 2: Using map
              ...colors.map((color) => Label(color)).toList(),
              
              SizedBox(height: 20),
              Label("Method 3: Dedicated Function", bold: true),
              // Method 3: Using dedicated function
              ...getColorLabels(),
            ],
          ),
        ),
      ),
    ),
  );
}

// Dedicated function for Method 3
List<Widget> getColorLabels() {
  return colors.map((color) => Label(color)).toList();
}

class Label extends StatelessWidget {
  const Label(this.text, {super.key, this.bold = false});

  final bool bold;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontWeight: (bold ? FontWeight.bold : FontWeight.normal),
      ),
    );
  }
}