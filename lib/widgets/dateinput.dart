import 'package:flutter/material.dart';

class DateInput extends StatefulWidget {
  final TextEditingController controller;
  final String label;

  const DateInput({super.key, required this.controller, this.label = "Date"});

  @override
  State<DateInput> createState() => _DateInputState();
}

class _DateInputState extends State<DateInput> {
  @override
  void initState() {
    super.initState();
    // Valeur par défaut
    if (widget.controller.text.isEmpty) {
      widget.controller.text = DateTime.now().toIso8601String();
    }
  }

  Future<void> _pickDateTime() async {
    DateTime now = DateTime.now();

    // Date picker
    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: DateTime.tryParse(widget.controller.text) ?? now,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );

    if (pickedDate == null) return; // annulé

    // Time picker
    final TimeOfDay? pickedTime = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(
        DateTime.tryParse(widget.controller.text) ?? now,
      ),
    );

    DateTime finalDateTime = pickedDate;
    if (pickedTime != null) {
      finalDateTime = DateTime(
        pickedDate.year,
        pickedDate.month,
        pickedDate.day,
        pickedTime.hour,
        pickedTime.minute,
      );
    }

    // Stocke en ISO8601 (recommandé pour SQLite texte)
    widget.controller.text = finalDateTime.toIso8601String();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: _pickDateTime,
      child: AbsorbPointer(
        // Empêche la saisie manuelle (on force le picker)
        child: TextFormField(
          controller: widget.controller,
          decoration: InputDecoration(
            labelText: widget.label,
            hintText: 'Sélectionnez la date et l\'heure',
            prefixIconColor: const Color.fromARGB(255, 113, 182, 239),
            prefixIcon: const Icon(Icons.calendar_today),
            suffixIcon: IconButton(
              icon: const Icon(Icons.date_range),
              onPressed: _pickDateTime,
            ),
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          validator: (v) {
            if (v == null || v.isEmpty) return 'Veuillez sélectionner une date';
            if (DateTime.tryParse(v) == null) return 'Date invalide';
            return null;
          },
        ),
      ),
    );
  }
}
