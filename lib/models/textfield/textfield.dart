import 'package:flutter/widgets.dart';

class TextfieldItem {
  final String hintText;
  final TextEditingController controller;
  final FocusNode focusNode;

  final bool? multiLines;

  TextfieldItem({required this.hintText, required this.controller, this.multiLines, required this.focusNode});
}
