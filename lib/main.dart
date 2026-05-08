import 'package:flutter/material.dart';

void main() {
  runApp(MyWorkshopApp());
}

class MyWorkshopApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WorkshopScreen(),
    );
  }
}

class WorkshopScreen extends StatelessWidget {
  final List<Map<String, String>> dataWorkshop = [
    {
      "judul": "Workshop Flutter",
      "tanggal": "20 Mei 2026",
      "lokasi": "Gedung A",
      "kuota": "40 Peserta"
    },
    {
      "judul": "Workshop UI Design",
      "tanggal": "22 Mei 2026",
      "lokasi": "Aula Kampus",
      "kuota": "35 Peserta"
    },
    {
      "judul": "Workshop Mobile App",
      "tanggal": "25 Mei 2026",
      "lokasi": "Lab Multimedia",
      "kuota": "25 Peserta"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Workshop Digital Kampus"),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: Container(
        color: Colors.teal.shade50,
        child: ListView.builder(
          padding: EdgeInsets.all(12),
          itemCount: dataWorkshop.length,
          itemBuilder: (context, index) {
            final workshop = dataWorkshop[index];

            return Card(
              elevation: 5,
              margin: EdgeInsets.only(bottom: 15),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: EdgeInsets.all(15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      workshop['judul']!,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 10),

                    Text("Tanggal : ${workshop['tanggal']}"),

                    SizedBox(height: 5),

                    Text("Lokasi : ${workshop['lokasi']}"),

                    SizedBox(height: 5),

                    Text("Kuota : ${workshop['kuota']}"),

                    SizedBox(height: 15),

                    Align(
                      alignment: Alignment.centerRight,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                        ),
                        onPressed: () {},
                        child: Text("Daftar"),
                      ),
                    )
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}