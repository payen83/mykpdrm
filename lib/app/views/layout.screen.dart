import 'package:flutter/material.dart';

class LayoutScreen extends StatelessWidget {
  const LayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    String description = 'This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description This is description ';
    return  Scaffold(
      appBar: AppBar(title: Text('Layout'), backgroundColor: Theme.of(context).colorScheme.inversePrimary),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.asset('assets/images/lake.jpg',
              width: 600,
              height: 240,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(bottom: 8),
                          child: Text('Koperasi Polis DiRaja Malaysia',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Text('Jalan Sultan Sulaiman, Kuala Lumpur', style: TextStyle(color: Colors.blueGrey),)
                      ],
                    )
                  ),
                  Icon(Icons.mood, color: Colors.redAccent),
                  Text('41')
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  IconText(icon: Icons.call, label: 'Call'),
                  IconText(icon: Icons.near_me, label: 'Navigate'),
                  IconText(icon: Icons.share, label: 'Share'),
                ],
              ),
            ),
            Padding(padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 16),
              child: Text(description, softWrap: true, textAlign: TextAlign.justify),
            )
          ],
        ),
      ),
    );
  }
}

class IconText extends StatelessWidget {
  const IconText({
    super.key,
    required this.icon,
    required this.label
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(icon, color: Colors.purple,),
        SizedBox(height: 18,),
        Text(label, style: TextStyle(fontSize: 14, color: Colors.purple),)
      ],
    );
  }
}

