import 'package:flutter/material.dart';

class Inicio extends StatelessWidget {
  const Inicio({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Joel Abed Rojas Mejía 6I"),
        backgroundColor: Colors.blueGrey[50],
        actions: const [Icon(Icons.cloud), Icon(Icons.wb_sunny)],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "¿Quién quiere encajar, cuando nació para sobresalir?",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.w300),
            ),
            const SizedBox(height: 20),
            // Reemplaza con tu URL de GitHub Raw
            Image.network(
              'https://private-user-images.githubusercontent.com/229819335/556951834-8044501a-f629-4770-8c08-245e75be4cd6.png?jwt=eyJ0eXAiOiJKV1QiLCJhbGciOiJIUzI1NiJ9.eyJpc3MiOiJnaXRodWIuY29tIiwiYXVkIjoicmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbSIsImtleSI6ImtleTUiLCJleHAiOjE3NzI0NjMzMTEsIm5iZiI6MTc3MjQ2MzAxMSwicGF0aCI6Ii8yMjk4MTkzMzUvNTU2OTUxODM0LTgwNDQ1MDFhLWY2MjktNDc3MC04YzA4LTI0NWU3NWJlNGNkNi5wbmc_WC1BbXotQWxnb3JpdGhtPUFXUzQtSE1BQy1TSEEyNTYmWC1BbXotQ3JlZGVudGlhbD1BS0lBVkNPRFlMU0E1M1BRSzRaQSUyRjIwMjYwMzAyJTJGdXMtZWFzdC0xJTJGczMlMkZhd3M0X3JlcXVlc3QmWC1BbXotRGF0ZT0yMDI2MDMwMlQxNDUwMTFaJlgtQW16LUV4cGlyZXM9MzAwJlgtQW16LVNpZ25hdHVyZT1lOWUzYmNmZTM3NjBhZTRiNWUzOTgwMTkyNmViZGJlYTQxZjNkMGNlODFkZmI3NjFhYTFiY2JmZDYxOTUxNDhhJlgtQW16LVNpZ25lZEhlYWRlcnM9aG9zdCJ9.VWAmaCcgDQo6alE-QAP1x4galdlR1eGpy43wXIDVMyw',
              height: 300,
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/pantalla2'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
              ),
              child: const Text('Today Weather'),
            ),
          ],
        ),
      ),
    );
  }
}
