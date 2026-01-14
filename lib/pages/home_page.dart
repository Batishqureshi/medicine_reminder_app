import 'package:flutter/material.dart';
import 'package:medicine_reminder_app/providers/medicine_provider.dart';
import 'package:medicine_reminder_app/pages/add_medicine.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final provider = Provider.of<MedicineProvider>(context, listen: false);
      provider.loadMedicines();
    });
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<MedicineProvider>(context);
    final boxKeys = provider.box.keys.toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Medicine Reminder",
          style: Theme.of(context).textTheme.titleLarge,
        ),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: provider.medicineList.isNotEmpty
          ? ListView.builder(
              itemCount: provider.medicineList.length,
              itemBuilder: (context, index) {
                final meds = provider.medicineList[index];
                final key = boxKeys[index] as int;

                return Column(
                  children: [
                    Dismissible(
                      key: ValueKey(key),
                      background: Container(color: Colors.red),
                      onDismissed: (direction) {
                        provider.deleteByKey(key);
                      },
                      child: ListTile(
                        title: Text(meds.formattedTime),
                        subtitle: Text("${meds.name} - ${meds.dose}"),
                      ),
                    ),
                    Divider(),
                  ],
                );
              },
            )
          : Center(child: Text("Nothing to show here")),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => AddMedicine()),
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}