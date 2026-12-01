import 'package:flutter/widgets.dart';

const expenseDescriptionCharacterLimit = 200;

String? expenseDescriptionError(String? value, {String? savedDescription}) {
  final description = value ?? '';
  if (description == savedDescription) return null;
  return description.characters.length > expenseDescriptionCharacterLimit
      ? 'Use $expenseDescriptionCharacterLimit characters or fewer.'
      : null;
}
