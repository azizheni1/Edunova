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

import 'dart:convert';

import 'package:http/http.dart' as http;

// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
Future envoiMail(
  String? nom,
  String? email,
  String? sujet,
  String? message,
) async {
  nom = nom ?? '';
  email = email ?? '';
  sujet = sujet ?? '';
  message = message ?? '';
  final url = Uri.parse("https://api.emailjs.com/api/v1.0/email/send");
  const service_id = "service_001x8qs";
  const template_id = "template_8ja9a92";
  const user_id = "1NHZd60kb5pm1dLTa";

  final response = await http.post(url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        "service_id": service_id,
        "template_id": template_id,
        "user_id": user_id,
        "template_params": {
          "title": sujet,
          "send_to": email,
          "name": nom,
          "message": message,
        }
      }));
  return response.statusCode;
}
