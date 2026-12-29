import 'package:material_ui/material_ui.dart';

const gearList = [
  {'name': 'Canon EOS R6', 'price': 'Rs 2,500 / day'},
  {'name': 'DJI Mini 4 Pro', 'price': 'Rs 3,000 / day'},
  {'name': 'Sony A7 IV', 'price': 'Rs 2,800 / day'},
  {'name': 'Nikon Z6 II', 'price': 'Rs 2,200 / day'},
  {'name': 'GoPro Hero', 'price': 'Rs 1,000 / day'},
  {'name': 'DJI Ronin Gimbal', 'price': 'Rs 1,500 / day'},
  {'name': 'Canon 70-200mm Lens', 'price': 'Rs 1,200 / day'},
  {'name': 'Rode Wireless Mic', 'price': 'Rs 700 / day'},
  {'name': 'LED Light Kit', 'price': 'Rs 600 / day'},
  {'name': 'Tripod', 'price': 'Rs 300 / day'},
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
