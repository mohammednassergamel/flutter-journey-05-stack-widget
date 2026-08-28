import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.cyanAccent,

        appBar: AppBar(
          title: const Text("Flutter Journey #05 —> Stack"),
          centerTitle: true,
          foregroundColor: Colors.black,
        ),

        body: Center(
          child: Container(
            width: 300,
            height: 300,

            child: Stack(
              children: [
                // الصورة
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.black, width: 1.5),
                  ),

                  child: ClipRRect(
                    borderRadius: BorderRadiusGeometry.circular(20),

                    child: Image.asset(
                      'assets/images/images.jpg',

                      width: 300,
                      height: 300,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),

                // النص فوق الصورة
                Positioned(
                  top: 10,
                  right: 22,
                  child: Text(
                    'الله اكبر',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 25,
                      fontFamily: 'Merriweather',
                    ),
                  ),
                ),

                // الأيقونة أسفل الصورة
                Positioned(
                  right: 10,
                  bottom: 10,
                  child: Icon(Icons.bookmark_border, size: 35),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
