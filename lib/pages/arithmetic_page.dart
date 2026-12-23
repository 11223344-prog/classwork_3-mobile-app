
import 'package:material_ui/material_ui.dart';

class ArithmeticPage extends StatelessWidget {
  const ArithmeticPage({super.key});

  @override
  Widget build(BuildContext context) {
    final num1Controller = TextEditingController();
    final num2Controller = TextEditingController();

    return SizedBox.expand(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: num1Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter First Number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: num2Controller,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter Second Number',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ElevatedButton(
                  onPressed: () => calculate(
                    context, num1Controller, num2Controller, '+'),
                  child: const Text('Add'),
                ),
                ElevatedButton(
                  onPressed: () => calculate(
                    context, num1Controller, num2Controller, '-'),
                  child: const Text('Subtract'),
                ),
                ElevatedButton(
                  onPressed: () => calculate(
                    context, num1Controller, num2Controller, '*'),
                  child: const Text('Multiply'),
                ),
                ElevatedButton(
                  onPressed: () => calculate(
                    context, num1Controller, num2Controller, '/'),
                  child: const Text('Divide'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void calculate(
    BuildContext context,
    TextEditingController num1Controller,
    TextEditingController num2Controller,
    String operation,
  ) {
    double? num1 = double.tryParse(num1Controller.text);
    double? num2 = double.tryParse(num2Controller.text);

    if (num1 == null || num2 == null) {
      showResult(context, 'Please enter valid numbers.');
      return;
    }

    if (operation == '/' && num2 == 0) {
      showResult(context, 'Cannot divide by zero.');
      return;
    }

    double result;

    switch (operation) {
      case '+':
        result = num1 + num2;
        break;
      case '-':
        result = num1 - num2;
        break;
      case '*':
        result = num1 * num2;
        break;
      default:
        result = num1 / num2;
    }

    showResult(context, 'Result = $result');
  }

  void showResult(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Arithmetic Result'),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }
}