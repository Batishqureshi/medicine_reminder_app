import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
part 'medicine_model.g.dart';

@HiveType(typeId: 0)
class MedicineModel extends HiveObject{

  @HiveField(0)
  String name;

  @HiveField(1)
  String dose;

  @HiveField(2)
  DateTime time;

  MedicineModel(this.name, this.dose, this.time);

  String get formattedTime{
    return DateFormat.jm().format(time);
  } 

}