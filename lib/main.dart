import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// c-Sushmoy

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 180, 243, 190),
          title: Text(
            "Center Title for Column & Row Layout",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildNumberContainer(
                  "1",
                   const Color(0XFFf34338),
                ),
                SizedBox(width: 20),
                buildNumberContainer(
                  "2",
                  const Color(0XFF4db255),
                ),
                SizedBox(width: 20),
                buildNumberContainer(
                  "3",
                  const Color(0XFF2b93eb),
                ),
              ],
            ),
            SizedBox(height: 40),
            Container(
              padding: EdgeInsets.all(20),
              color: Color(0XFFff970d),
              child: Text(
                "Large Container",
                style: TextStyle(
                  color: Color.fromARGB(255, 255, 255, 255),
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                buildTextContainer(
                  "Left",
                   const Color(0XFF9b28ac),
                ),
                SizedBox(width: 20),
                buildTextContainer(
                  "Right",
                  const Color(0XFF009a81),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildNumberContainer(String text, Color color) {
    return Container(
      height: 50,
      width: 50,
      color: color,
      alignment: Alignment.center,
      child: Text(
        text,
        style: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget buildTextContainer(String text, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      color: color,
      child: Text(
        text,
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}