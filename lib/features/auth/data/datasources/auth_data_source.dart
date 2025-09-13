import 'package:flutter/material.dart';
import 'package:flutter_easy_track/private/database.dart';

class AuthDataSource {
  Future<String> login(String email, String password) async {
    try {
      final data = await Database.supabase
          .from("users")
          .select("id")
          .eq("email", email)
          .eq("password", password);
      if (data.isEmpty) {
        throw Exception("error login");
      }
      debugPrint("user_id: ${data.first}");
      return data.first["id"];
    } catch (e) {
      debugPrint(e.toString());
      throw Exception(e);
    }
  }
}
