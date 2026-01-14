import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:medicine_reminder_app/providers/medicine_provider.dart';
import 'package:provider/provider.dart';

class AddMedicine extends StatelessWidget {
  AddMedicine({super.key});

  TimeOfDay selectedTime = TimeOfDay.now();

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController();
    final doseController = TextEditingController();

    final provider = Provider.of<MedicineProvider>(context);

    return Scaffold(
      body: SafeArea(
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  "Add a Medicine: ",
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Name: "),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: nameController,
                  decoration: InputDecoration(border: OutlineInputBorder()),
                ),
              ),

              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text("Dose: "),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: TextField(
                  controller: doseController,
                  decoration: InputDecoration(border: OutlineInputBorder()),
                ),
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: ElevatedButton(
                      onPressed: () async {
                        final TimeOfDay? pickedTime = await showTimePicker(
                          context: context,
                          initialTime: selectedTime,
                          initialEntryMode: TimePickerEntryMode.dial,
                        );
                        if (pickedTime != null) {
                          selectedTime = pickedTime;
                        }
                      },
                      child: Text("Set Time"),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: ElevatedButton(
                      onPressed: () {
                        if (nameController.text.isEmpty ||
                            doseController.text.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Please fill all fields"),
                            ),
                          );
                          return;
                        }
                        final now = DateTime.now();
                        final DateTime medicineTime = DateTime(
                          now.year,
                          now.month,
                          now.day,
                          selectedTime.hour,
                          selectedTime.minute,
                        );
                        provider.add(
                          nameController.text,
                          doseController.text,
                          medicineTime,
                        );
                      },
                      child: Text("Save"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
