
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MaterialApp(
    debugShowCheckedModeBanner: false,
    home: LatihanOverflow(),
  ));
}

class LatihanOverflow extends StatelessWidget {
  const LatihanOverflow({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Latihan Overflow')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: const [
            Icon(Icons.coffee, size: 35),
            SizedBox(width: 12),
            Expanded(
              child: Text(
               'Kopi Sidikalang merupakan kopi robusta khas Dairi dengan kualitas pilihan dan aroma yang sangat khas serta memiliki cita rasa istimewa.',
             ),
            ),
          ],
        ),
      ),
    );
  }
}
