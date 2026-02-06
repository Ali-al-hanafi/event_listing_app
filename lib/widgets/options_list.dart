import 'package:flutter/material.dart';

class OptionsList extends StatelessWidget {
  const OptionsList({
    super.key,
    required this.title,
    this.onTap,
    this.leading,
    this.titleColor,
  });

  final String title;
  final Color? titleColor;
  final Widget? leading;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: ListTile(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            leading: leading,
            title: Text(
              title,
              style: TextStyle(
                color: titleColor ?? Theme.of(context).colorScheme.onSurface,
              ),
            ),
            trailing: Icon(
              Icons.arrow_forward_ios,
              size: 16,
              color: titleColor,
            ),
          ),
        ),
      ),
    );
  }
}
