import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:medicine_reminder_app/models/medicine_model.dart';
import 'package:medicine_reminder_app/services/notification_service.dart';

class MedicineProvider extends ChangeNotifier {
  final Box<MedicineModel> _box = Hive.box<MedicineModel>('medicines');

  Box<MedicineModel> get box => _box;

  List<MedicineModel> _medicineList = [];
  List<MedicineModel> get medicineList => _medicineList;

  void loadMedicines() {
    _medicineList = _box.values.toList();
    _medicineList.sort((a, b) => a.time.compareTo(b.time));
    notifyListeners();
  }

  Future<void> add(String name, String dose, DateTime time) async {
    final medicine = MedicineModel(name, dose, time);
    final key = await _box.add(medicine);
    await NotificationService.scheduleMedicineReminder(
        id: key, time: time, medicineName: name);
    loadMedicines();
  }

  Future<void> deleteByKey(int key) async {
    await _box.delete(key);
    await NotificationService.cancelNotification(key);
    loadMedicines();
  }
}