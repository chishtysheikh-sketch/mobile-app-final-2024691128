import 'package:material_ui/material_ui.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: const Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 70,
              backgroundImage: AssetImage('assets/images/me.jpg'),
            ),
            SizedBox(height: 16),
            Text(
              'CHISHTIA NION UTSHO',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text('Student ID: 2024691128', style: TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
