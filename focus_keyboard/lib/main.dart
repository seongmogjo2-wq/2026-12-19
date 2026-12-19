import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: FocusKeyboard()));
}

class FocusKeyboard extends StatefulWidget {
  const FocusKeyboard({super.key});

  @override
  State<FocusKeyboard> createState() => _FocusKeyboardState();
}

class _FocusKeyboardState extends State<FocusKeyboard> {
  FocusNode focus1 = FocusNode();
  FocusNode focus2 = FocusNode();

  @override
  void dispose() {
    focus1.dispose();
    focus2.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            TextField(
              focusNode: focus1,
              decoration: InputDecoration(labelText: '입력칸 1'),
            ),
            TextField(
              focusNode: focus2,
              decoration: InputDecoration(labelText: '입력칸 2'),
            ),
            ElevatedButton(
              onPressed: () {
                focus1.requestFocus();
              },
              child: Text('입력칸 1로 이동'),
            ),
            ElevatedButton(
              onPressed: () {
                focus2.requestFocus();
              },
              child: Text('입력칸 2로 이동'),
            ),
            ElevatedButton(
              onPressed: () {
                FocusScope.of(context).unfocus();
              },
              child: Text('키보드 내리기'),
            ),
          ],
        ),
      ),
    );
  }
}
