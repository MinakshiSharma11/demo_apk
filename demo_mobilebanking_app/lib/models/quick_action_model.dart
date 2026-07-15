import 'package:flutter/material.dart';

enum QuickActionType {
  transfer,
  accounts,
  statement,
  support,
}

class QuickActionModel {
  final QuickActionType type;
  final String label;
  final IconData icon;

  const QuickActionModel({
    required this.type,
    required this.label,
    required this.icon,
  });
}