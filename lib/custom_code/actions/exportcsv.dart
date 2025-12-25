// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:convert' show utf8;
import 'package:download/download.dart';

Future exportcsv(List<TrainingRecord> list) async {
  // Add your function code here!
  list = list ?? [];

  String fileContent = "title, description, course , difficulty ,details";

  list.asMap().forEach((index, record) => fileContent = fileContent +
      "/n" +
      record.taskTitle.toString() +
      "," +
      record.taskDescription.toString() +
      "," +
      record.selectCourse.toString() +
      "," +
      record.difficulty.toString() +
      "," +
      record.details.toString());

  final fileName = "ListDesTaches" + DateTime.now().toString() + ".csv";
  var bytes = utf8.encode(fileContent);

  final stream = Stream.fromIterable(bytes);
  return download(stream, fileName);
}
