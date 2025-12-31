import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _baseUrl = 'https://dummyjson.com';

  Future<String> fetchRandomMessage() async {
    try {
      final response = await http.get(
        Uri.parse('$_baseUrl/comments?limit=10'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        debugPrint("printing data ==> $data");
        final comments = data['comments'] as List;
        if (comments.isNotEmpty) {

          final randomIndex = DateTime.now().millisecondsSinceEpoch % comments.length;
          return comments[randomIndex]['body'] as String;
        }
      }
      return 'Hello! How are you?';
    } catch (e) {
      return 'Hello! How are you?';
    }
  }

  Future<Map<String, dynamic>?> fetchWordMeaning(String word) async {
    try {
      final response = await http.get(
        Uri.parse('https://api.dictionaryapi.dev/api/v2/entries/en/$word'),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body) as List;
        if (data.isNotEmpty) {
          final entry = data[0];
          final meanings = entry['meanings'] as List;
          if (meanings.isNotEmpty) {
            final meaning = meanings[0];
            final definitions = meaning['definitions'] as List;
            if (definitions.isNotEmpty) {
              return {
                'word': entry['word'],
                'definition': definitions[0]['definition'],
                'partOfSpeech': meaning['partOfSpeech'],
              };
            }
          }
        }
      }
      return null;
    } catch (e) {
      return null;
    }
  }
}

