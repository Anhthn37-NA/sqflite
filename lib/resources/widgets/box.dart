import 'package:flutter/material.dart';
class Box extends StatelessWidget {
  const Box({super.key});

  @override
  Widget build(BuildContext context) {
    print("Widget Box đc build");
    return SizedBox(
      height: 50,
    );
  }
}
