import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: Constraint()));
}

class Constraint extends StatefulWidget {
  const Constraint({super.key});

  @override
  State<Constraint> createState() => _ConstraintState();
}

class _ConstraintState extends State<Constraint> {
  double width = 300;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Slider(
              min: 200,
              max: 300,
              value: width,
              onChanged: (value) {
                setState(() {
                  width = value;
                });
              },
            ),
            Text('SizedBox'),
            SizedBox(
              width: width,
              child: Container(width: 100, height: 50, color: Colors.red),
            ),
            Text('Center'),
            SizedBox(
              width: width,
              height: 50,
              child: Center(
                child: Container(width: 100, height: 50, color: Colors.red),
              ),
            ),
            Text('Row'),
            SizedBox(
              width: width,
              child: Row(
                children: [
                  Container(width: 100, height: 50, color: Colors.red),
                  Container(width: 100, height: 50, color: Colors.yellow),
                  Container(width: 100, height: 50, color: Colors.blue),
                ],
              ),
            ),
            Text('Expanded'),
            SizedBox(
              width: width,
              child: Row(
                children: [
                  Expanded(child: Container(height: 50, color: Colors.red)),
                  Expanded(child: Container(height: 50, color: Colors.yellow)),
                  Expanded(child: Container(height: 50, color: Colors.blue)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
