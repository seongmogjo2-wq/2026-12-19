import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(home: KeyState()));
}

class KeyState extends StatefulWidget {
  const KeyState({super.key});

  @override
  State<KeyState> createState() => _KeyStateState();
}

class _KeyStateState extends State<KeyState> {
  List<int> items = [1, 2, 3];
  Map<int, int> counts = {1: 0, 2: 0, 3: 0};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Text('Key 없음'),
            for (int item in items) Item(number: item),
            Text('Key 있음'),
            for (int item in items) Item(key: ValueKey(item), number: item),
            Text('부모 상태'),
            for (int item in items)
              TextButton(
                onPressed: () {
                  setState(() {
                    counts[item] = counts[item]! + 1;
                  });
                },
                child: Text('버튼 $item: ${counts[item]}'),
              ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  items = items.reversed.toList();
                });
              },
              child: Text('순서 바꾸기'),
            ),
          ],
        ),
      ),
    );
  }
}

class Item extends StatefulWidget {
  const Item({super.key, required this.number});

  final int number;

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        setState(() {
          count++;
        });
      },
      child: Text('버튼 ${widget.number}: $count'),
    );
  }
}
