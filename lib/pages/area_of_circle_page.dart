
import 'package:material_ui/material_ui.dart';

class AreaOfCirclePage extends StatelessWidget {
  const AreaOfCirclePage({super.key});

  @override
  Widget build(BuildContext context) {
    final radiusController = TextEditingController();

    return SizedBox.expand(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: radiusController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter Radius',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                double? radius =
                    double.tryParse(radiusController.text);

                if (radius == null || radius < 0) {
                  showResult(context, 'Enter a valid radius.');
                  return;
                }

                double area = 3.14159 * radius * radius;

                showResult(
                  context,
                  'Area of Circle = $area',
                );
              },
              child: const Text('Calculate Area'),
            ),
          ],
        ),
      ),
    );
  }

  void showResult(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Circle Area'),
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