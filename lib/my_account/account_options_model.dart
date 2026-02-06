import 'package:flutter/material.dart';

enum AccountOptionType { normal, destructive }

class AccountOption {
  final String title;
  final IconData icon;
  final String? path;
  final AccountOptionType type;

  const AccountOption({
    required this.title,
    required this.icon,
    this.path,
    this.type = AccountOptionType.normal,
  });
}
