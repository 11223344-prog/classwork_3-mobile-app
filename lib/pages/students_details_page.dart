import 'package:material_ui/material_ui.dart';

class StudentsDetailsPage extends StatelessWidget {
  const StudentsDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final firstnameController = TextEditingController();
    final lastNameController = TextEditingController();

    final departmentNotifier = ValueNotifier<String?>(null);
    final genderNotifier = ValueNotifier<String?>(null);

    return Padding(
      padding: const EdgeInsets.all(16),

      child: ListView(
        children: [
          // First Name
          TextFormField(
            controller: firstnameController,
            decoration: const InputDecoration(
              labelText: 'First Name',
              hintText: 'Enter first name',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person),
            ),
          ),

          const SizedBox(height: 15),

          // Last Name
          TextFormField(
            controller: lastNameController,
            decoration: const InputDecoration(
              labelText: 'Last Name',
              hintText: 'Enter last name',
              border: OutlineInputBorder(),
              prefixIcon: Icon(Icons.person_outline),
            ),
          ),

          const SizedBox(height: 15),

          // Department
          ValueListenableBuilder<String?>(
            valueListenable: departmentNotifier,
            builder: (context, department, child) {
              return DropdownButtonFormField<String>(
                initialValue: department,
                decoration: const InputDecoration(
                  labelText: 'Select Department',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.school),
                ),

                items: ['BCA', 'BBA', 'BIT', 'BSc CSIT', 'BIM'].map((item) {
                  return DropdownMenuItem<String>(
                    value: item,
                    child: Text(item),
                  );
                }).toList(),

                onChanged: (value) {
                  departmentNotifier.value = value;
                },
              );
            },
          ),

          const SizedBox(height: 15),

          // Gender
          const Text(
            'Select Gender',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          ValueListenableBuilder<String?>(
            valueListenable: genderNotifier,
            builder: (context, gender, child) {
              return Column(
                children: [
                  RadioListTile<String>(
                    title: const Text('Male'),
                    value: 'Male',
                    groupValue: gender,
                    onChanged: (value) {
                      genderNotifier.value = value;
                    },
                  ),

                  RadioListTile<String>(
                    title: const Text('Female'),
                    value: 'Female',
                    groupValue: gender,
                    onChanged: (value) {
                      genderNotifier.value = value;
                    },
                  ),

                  RadioListTile<String>(
                    title: const Text('Other'),
                    value: 'Other',
                    groupValue: gender,
                    onChanged: (value) {
                      genderNotifier.value = value;
                    },
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 20),

          // Submit Button
          SizedBox(
            height: 50,
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                ('First Name: ${firstnameController.text}');

                ('Last Name: ${lastNameController.text}');

                ('Department: ${departmentNotifier.value}');

                ('Gender: ${genderNotifier.value}');

                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Student details submitted successfully!'),
                  ),
                );
              },

              child: const Text('Submit', style: TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }
}
