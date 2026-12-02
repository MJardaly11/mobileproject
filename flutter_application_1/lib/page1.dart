import 'package:material_ui/material_ui.dart';

import 'page2.dart';
import 'employee.dart';

class Page1 extends StatefulWidget {
  const Page1({super.key});

  @override
  State<Page1> createState() => _Page1State();
}

class _Page1State extends State<Page1> {
  final TextEditingController controllerName = TextEditingController();
  final TextEditingController controllerAmperes = TextEditingController();
  final TextEditingController controllerRate = TextEditingController();

  @override
  void dispose() {
    controllerName.dispose();
    controllerAmperes.dispose();
    controllerRate.dispose();
    super.dispose();
  }

  void openPage2() {
    try {
      String name = controllerName.text;
      int amperes = int.parse(controllerAmperes.text);
      double rate = double.parse(controllerRate.text);
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (context) => Page2(employee: Employee(name, amperes, rate)),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text('error')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Generator Bills')),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 10),
            SizedBox(
              width: 200,
              child: TextField(
                controller: controllerName,
                keyboardType: TextInputType.name,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter name',
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: 200,
              child: TextField(
                controller: controllerAmperes,
                keyboardType: TextInputType.numberWithOptions(),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter nb of amperes',
                ),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: 200,
              child: TextField(
                controller: controllerRate,
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'Enter rate',
                ),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: openPage2,
              child: const Icon(Icons.navigate_next, size: 50),
            ),
          ],
        ),
      ),
    );
  }
}
