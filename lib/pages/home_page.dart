

import 'package:material_ui/material_ui.dart';
const gearList = [
  {'name': 'Canon EOS R6', 'price': 'Rs 2,500 / day'},
  {'name': 'DJI Mini 4 Pro', 'price': 'Rs 3,000 / day'},
];

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: gearList.length,
      itemBuilder: (context, index) => ListTile(
        leading: const Icon(Icons.camera_alt),
        title: Text(gearList[index]['name']!),
        subtitle: Text(gearList[index]['price']!),
      ),
    );
  }
}