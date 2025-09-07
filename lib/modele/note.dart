// ignore: file_names
//import 'package:flutter/foundation.dart';
class Note {
  int? id;
  String titre;
  DateTime date;
  String noteTexte;

  Note({
    this.id,
    required this.titre,
    required this.date,
    required this.noteTexte,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'titre': titre,
      'date': date.toIso8601String(),
      'noteTexte': noteTexte,
    };
  }

  // METHODE fromMap
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      titre: map['titre'],
      date: DateTime.parse(map['date']),
      noteTexte: map['noteTexte'],
    );
  }
}
