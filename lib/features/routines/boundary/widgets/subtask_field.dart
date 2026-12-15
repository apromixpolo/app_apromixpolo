import 'package:material_ui/material_ui.dart';

/// A subtask being edited in the form. [id] is null for a new one.
class SubtaskField {
  SubtaskField({this.id, String name = ''})
      : controller = TextEditingController(text: name);

  final int? id;
  final TextEditingController controller;
}
