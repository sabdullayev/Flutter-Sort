import 'package:flutter/material.dart';
import 'Classes.dart';

class Header extends StatelessWidget {
  final String title;
  const Header(this.title, {Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        color: TestAppColors.text,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
