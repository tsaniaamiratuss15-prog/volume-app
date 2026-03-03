import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  final List<Map<String, dynamic>> menu = [
    {"title": "Kubus", "page": KubusPage()},
    {"title": "Tabung", "page": TabungPage()},
    {"title": "Bola", "page": BolaPage()},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Kalkulator Volume"),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: ListView.builder(
          itemCount: menu.length,
          itemBuilder: (context, index) {
            return Card(
              elevation: 4,
              margin: EdgeInsets.only(bottom: 15),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
              child: ListTile(
                title: Text(
                  menu[index]["title"],
                  style: TextStyle(fontSize: 18),
                ),
                trailing: Icon(Icons.arrow_forward_ios),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => menu[index]["page"]),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

class KubusPage extends StatefulWidget {
  @override
  _KubusPageState createState() => _KubusPageState();
}

class _KubusPageState extends State<KubusPage> {
  final controller = TextEditingController();
  double hasil = 0;

  void hitung() {
    double s = double.parse(controller.text);
    setState(() {
      hasil = pow(s, 3).toDouble();
    });
  }

  @override
  Widget build(BuildContext context) {
    return buildSingleInput("Volume Kubus", "Masukkan Sisi", controller, hitung, hasil);
  }
}

class TabungPage extends StatefulWidget {
  @override
  _TabungPageState createState() => _TabungPageState();
}

class _TabungPageState extends State<TabungPage> {
  final rController = TextEditingController();
  final tController = TextEditingController();
  double hasil = 0;

  void hitung() {
    double r = double.parse(rController.text);
    double t = double.parse(tController.text);
    setState(() {
      hasil = pi * r * r * t;
    });
  }

  @override
  Widget build(BuildContext context) {
    return buildDoubleInput("Volume Tabung", "Jari-jari", "Tinggi",
        rController, tController, hitung, hasil);
  }
}

class BolaPage extends StatefulWidget {
  @override
  _BolaPageState createState() => _BolaPageState();
}

class _BolaPageState extends State<BolaPage> {
  final controller = TextEditingController();
  double hasil = 0;

  void hitung() {
    double r = double.parse(controller.text);
    setState(() {
      hasil = (4 / 3) * pi * pow(r, 3);
    });
  }

  @override
  Widget build(BuildContext context) {
    return buildSingleInput("Volume Bola", "Masukkan Jari-jari", controller, hitung, hasil);
  }
}

Widget buildSingleInput(String title, String hint,
    TextEditingController controller, VoidCallback hitung, double hasil) {
  return Scaffold(
    appBar: AppBar(title: Text(title)),
    body: Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: hint,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15)),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: hitung,
            style: ElevatedButton.styleFrom(
              minimumSize: Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
            ),
            child: Text("Hitung"),
          ),
          SizedBox(height: 20),
          Text(
            "Hasil: ${hasil.toStringAsFixed(2)}",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          )
        ],
      ),
    ),
  );
}

Widget buildDoubleInput(String title, String hint1, String hint2,
    TextEditingController c1, TextEditingController c2,
    VoidCallback hitung, double hasil) {
  return Scaffold(
    appBar: AppBar(title: Text(title)),
    body: Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          TextField(
            controller: c1,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: hint1,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15)),
            ),
          ),
          SizedBox(height: 15),
          TextField(
            controller: c2,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              hintText: hint2,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15)),
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: hitung,
            style: ElevatedButton.styleFrom(
              minimumSize: Size(double.infinity, 50),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15)),
            ),
            child: Text("Hitung"),
          ),
          SizedBox(height: 20),
          Text(
            "Hasil: ${hasil.toStringAsFixed(2)}",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          )
        ],
      ),
    ),
  );
}