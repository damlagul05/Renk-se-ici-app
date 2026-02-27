import 'package:flutter/material.dart';

class colordisplay extends StatelessWidget {
  const colordisplay({
    super.key,
    required this.selectedcolor,
    required this.iscircular,
  });

  final Color selectedcolor;
  final bool iscircular;

  @override
  Widget build(BuildContext context) {
    final devicesize = MediaQuery.of(context).size;
    final containersize =
        devicesize.shortestSide *
        0.3; //uygulamanın emilatör cihazının boyutlarını alarak ona göre ayarlama yapmayı sağlar.
    return Container(
      width: containersize,
      height: containersize,
      decoration: BoxDecoration(
        color: selectedcolor,
        borderRadius: BorderRadius.circular(
          iscircular ? containersize / 2 : 10,
        ),
        boxShadow: [
          BoxShadow(
            color: selectedcolor,
            blurRadius: 10, //blurluk derecesi
            spreadRadius: 2, //gölgeyi büyütüyor
          ),
        ],
      ),
    );
  }
}
