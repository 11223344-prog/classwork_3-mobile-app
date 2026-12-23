
import 'package:material_ui/material_ui.dart';

class SimpleInterestPage extends StatelessWidget {
  const SimpleInterestPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pController = TextEditingController();
    final rController = TextEditingController();
    final tController = TextEditingController();

    return SizedBox.expand(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: pController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter Principal Amount',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: rController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter Rate (%)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: tController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Enter Time (Years)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                double? p = double.tryParse(pController.text);
                double? r = double.tryParse(rController.text);
                double? t = double.tryParse(tController.text);

                if (p == null || r == null || t == null ||
                    p < 0 || r < 0 || t < 0) {
                  showResult(context, 'Enter valid values.');
                  return;
                }

                double si = (p * r * t) / 100;

                showResult(
                  context,
                  'Simple Interest = $si',
                );
              },
              child: const Text('Calculate Interest'),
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
        title: const Text('Simple Interest'),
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