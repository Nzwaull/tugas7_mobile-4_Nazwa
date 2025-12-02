import 'package:flutter/material.dart';
import 'package:tugas7/themeprovider.dart';
import 'package:tugas7/userprovider.dart';
import 'package:provider/provider.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});

  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final providerTema = Provider.of<ThemeProvider>(context);
    final userProvider = Provider.of<UserProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text('Pengaturan Tema'), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ======== switch tema ========
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Dark Mode'),
                Switch(
                  value: providerTema.isDarkMode,
                  onChanged: (value) {
                    providerTema.toggleTheme(value);
                  },
                ),
              ],
            ),

            SizedBox(height: 30),

            // ======== input username ========
            TextField(
              controller: controller,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Nama pengguna',
              ),
            ),

            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                userProvider.setUsername(controller.text);
              },
              child: Text("Simpan Nama"),
            ),

            SizedBox(height: 20),

            Text(
              "Nama tersimpan: ${userProvider.username}",
              style: TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
    );
  }
}
