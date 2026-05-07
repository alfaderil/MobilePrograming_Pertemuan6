import 'package:flutter/material.dart';
import '../pertemuan/pertemuan6.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({super.key});

  @override
  Widget build(BuildContext context) {
    // List menu pertemuan
    final List<Map<String, dynamic>> menuItems = [
      {"title": "Pertemuan 5", "icon": Icons.menu_book, "color": Colors.blue, "page": null},
      {"title": "Pertemuan 6", "icon": Icons.menu_book, "color": Colors.green, "page": CheckboxPage()},
      {"title": "Pertemuan 7", "icon": Icons.menu_book, "color": Colors.orange, "page": null},
      {"title": "Pertemuan 8", "icon": Icons.menu_book, "color": Colors.purple, "page": null},
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("Dashboard", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: menuItems.length,
          itemBuilder: (context, index) {
            var item = menuItems[index];
            return InkWell(
              onTap: () {
                // Jika halaman tersedia, navigasi ke halaman tersebut
                if (item['page'] != null) {
                  Navigator.push(context, MaterialPageRoute(builder: (context) => item['page']));
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text("${item['title']} belum tersedia")),
                  );
                }
              },
              child: Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 2,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      backgroundColor: item['color'].withOpacity(0.2),
                      radius: 30,
                      child: Icon(item['icon'], color: item['color'], size: 30),
                    ),
                    const SizedBox(height: 16),
                    Text(item['title'], style: const TextStyle(fontWeight: FontWeight.bold)),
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