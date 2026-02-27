import 'package:flutter/material.dart';
import 'package:flutter_enksecici_app/pages/color_picker_page.dart';
import 'package:flutter_enksecici_app/theme/app_theme.dart';

void main(List<String> args) {
  runApp(myapp());
}

class myapp extends StatelessWidget {
  const myapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: apptheme.theme,
      home: colorpickerpage(),
    );
  }
}
