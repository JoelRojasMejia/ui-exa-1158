import 'package:flutter/material.dart';

class Pantalla2 extends StatelessWidget {
  const Pantalla2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Sky Monitor'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        actions: const [Icon(Icons.search), Icon(Icons.person)],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Probabilidad de Modelar ', style: TextStyle(fontSize: 18)),
                      Text('16:00'),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text('15°', style: TextStyle(fontSize: 80, fontWeight: FontWeight.w200)),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.cloudy_snowing),
                      SizedBox(width: 10),
                      Text('Nublado - poca lluvia'),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Divider(),
                  const SizedBox(height: 10),
                  const Text('hourly', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 20),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      HourWidget(hour: '19:00', temp: '15°'),
                      HourWidget(hour: '22:00', temp: '18°'),
                      HourWidget(hour: '01:00', temp: '13°'),
                      HourWidget(hour: '04:00', temp: '18°'),
                      HourWidget(hour: '07:00', temp: '21°', isSunny: true),
                    ],
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/pantalla3'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    ),
                    child: const Text('See 24 hours'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HourWidget extends StatelessWidget {
  final String hour;
  final String temp;
  final bool isSunny;

  const HourWidget({super.key, required this.hour, required this.temp, this.isSunny = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(hour),
        const SizedBox(height: 10),
        Icon(isSunny ? Icons.wb_sunny : Icons.cloudy_snowing, color: isSunny ? Colors.yellow : Colors.grey),
        const SizedBox(height: 10),
        Text(temp),
      ],
    );
  }
}
