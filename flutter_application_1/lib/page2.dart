import 'package:material_ui/material_ui.dart';

import 'employee.dart';

class Page2 extends StatelessWidget {
  final Employee employee;
  const Page2({required this.employee, super.key});

  @override
  Widget build(BuildContext context) {
    const TextStyle myTextStyle = TextStyle(fontSize: 24);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Generator Bills'),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 10),
            Container(
              width: 250,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: Colors.grey.shade800, width: 2),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('Name: ${employee.name}', style: myTextStyle),
                  Text('Amperes: ${employee.amperes}', style: myTextStyle),
                  Text('Rate: \$${employee.rate}', style: myTextStyle),
                  Text(
                    'Tax: \$${employee.tax.toStringAsFixed(0)}',
                    style: myTextStyle,
                  ),
                  Text(
                    'Total: \$${employee.total().toStringAsFixed(2)}',
                    style: myTextStyle,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Icon(Icons.navigate_before, size: 50),
            ),
          ],
        ),
      ),
    );
  }
}
