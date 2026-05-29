import 'package:flutter/material.dart';
import 'color_circle.dart';
import 'color_value_changer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ColorMixer(),
    );
  }
}

class ColorMixer extends StatefulWidget {
  const ColorMixer({super.key});

  @override
  State<ColorMixer> createState() => _ColorMixerState();
}

class _ColorMixerState extends State<ColorMixer> {
  double red = 0;
  double green = 0;
  double blue = 0;

  @override
  Widget build(BuildContext context) {
    Color currentColor = Color.fromRGBO(
      red.toInt(),
      green.toInt(),
      blue.toInt(),
      1,
    );

    return Scaffold(
      appBar: AppBar(title: const Text("RGB Color Mixer")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 20),

            ColorCircle(color: currentColor),

            const SizedBox(height: 30),

            ColorValueChanger(
              label: "Red",
              value: red,
              onChanged: (value) {
                setState(() {
                  red = value;
                });
              },
            ),

            ColorValueChanger(
              label: "Green",
              value: green,
              onChanged: (value) {
                setState(() {
                  green = value;
                });
              },
            ),

            ColorValueChanger(
              label: "Blue",
              value: blue,
              onChanged: (value) {
                setState(() {
                  blue = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
