import 'package:flutter/material.dart';

class coffePrefs extends StatefulWidget {
  const coffePrefs({super.key});

  @override
  State<coffePrefs> createState() => _coffePrefsState();
}

class _coffePrefsState extends State<coffePrefs> {
  
  int strength = 1;
  int sugar = 1;

  void increaseStrengths() {
    setState(() {
        strength = strength < 5 ? strength + 1 : 1;
    });
  }

  void increaseSugars() {
    setState(() {
      sugar = sugar < 5 ? sugar + 1 : 0;
    });
    
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Text('Strength: '),
            Text('$strength'),
            Image.asset('assets/img/coffee_bean.png', 
              width: 25,
              color: Colors.brown[100],
              colorBlendMode: BlendMode.multiply,
            ),
            Expanded(child: SizedBox(width: 50,)),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.brown,
                foregroundColor: Colors.white,
              ),
              onPressed: increaseStrengths,
              child: const Text('+'),
              )
          ],
        ),
        Row(
          children: [
            const Text('Sugars: '),
            Text('$sugar'),
            Image.asset('assets/img/sugar_cube.png', 
              width: 25,
              color: Colors.brown[100],
              colorBlendMode: BlendMode.multiply,
            ),
            Expanded(child: SizedBox(width: 50,)),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Colors.brown,
                foregroundColor: Colors.white,
              ),
              onPressed: increaseSugars,
              child: const Text('+'),
              )
          ],
        ),
      ],
    );
  }
}