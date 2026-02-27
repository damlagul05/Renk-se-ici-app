import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_enksecici_app/contans/colors.dart';
import 'package:flutter_enksecici_app/widgets/color_display.dart';
import 'package:fluttertoast/fluttertoast.dart';

class colorpickerpage extends StatefulWidget {
  const colorpickerpage({super.key});

  @override
  State<colorpickerpage> createState() => _colorpickerpageState();
}

class _colorpickerpageState extends State<colorpickerpage> {
  bool iscircular = false;
  bool iscolorname = true;
  void _rastgelerenksec() {
    final colors = renkler.keys.toList();
    final randomcolor = colors[Random().nextInt(colors.length)];
    setState(() {
      selectedcolor = randomcolor;
    });
  }

  void _renkkodunugoster() {
    Fluttertoast.showToast(
      msg:
          "RGB:(${selectedcolor.red},${selectedcolor.green},${selectedcolor.blue})",
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.BOTTOM,
      timeInSecForIosWeb: 1,
      backgroundColor: selectedcolor,
      textColor: Colors.white,
      fontSize: 16.0,
    );
  }

  void _containerseklinidegistir() {
    setState(() {
      iscircular = !iscircular;
    });
  }

  Color selectedcolor = Colors.blue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("renk seçici"),
        centerTitle: true,
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              setState(() {
                iscolorname = !iscolorname;
              });
            },
            itemBuilder: (context) {
              return [
                PopupMenuItem(
                  value: "a",
                  child: Row(
                    children: [
                      Icon(
                        iscolorname ? Icons.visibility_off : Icons.visibility,
                        size: 20,
                        color: Colors.black54,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        iscolorname ? "renk adını gizle" : "renk adını göster",
                      ),
                    ],
                  ),
                ),
              ];
            },
            icon: Icon(Icons.more_vert),
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              colordisplay(
                selectedcolor: selectedcolor,
                iscircular: iscircular,
              ),
              SizedBox(height: 10),
              iscolorname
                  ? Text(renkler[selectedcolor] ?? "seçilen renk")
                  : SizedBox(),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    DropdownButton<Color>(
                      value: selectedcolor,
                      hint: Text("renkler"),
                      items:
                          renkler.entries.map((entry) {
                            return DropdownMenuItem(
                              value: entry.key,
                              child: Row(
                                children: [
                                  Container(
                                    width: 20,
                                    height: 20,
                                    color:
                                        entry
                                            .key, //colors.red blue onlar key oluyor
                                  ),
                                  SizedBox(width: 4),
                                  Text(entry.value),
                                ],
                              ),
                            );
                          }).toList(),
                      onChanged: (value) {
                        setState(() {
                          selectedcolor = value!;
                        });
                      },
                    ),
                    ElevatedButton(
                      onPressed: _rastgelerenksec,
                      child: Text("rastgele renk"),
                    ),
                    IconButton(
                      onPressed: _renkkodunugoster,
                      icon: Icon(Icons.info),
                    ),
                    IconButton(
                      onPressed: () {
                        _containerseklinidegistir();
                      },
                      icon: Icon(
                        iscircular
                            ? Icons.square_outlined
                            : Icons.circle_outlined,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
