import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
  });

  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final columnChildren = <Widget>[
      Text(title, style: textTheme.headlineSmall),
    ];
    final rowChildren = <Widget>[
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: columnChildren,
        ),
      ),
    ];

    if (subtitle != null) {
      columnChildren.add(const SizedBox(height: 4));
      columnChildren.add(Text(subtitle!, style: textTheme.bodyMedium));
    }

    if (trailing != null) {
      rowChildren.add(trailing!);
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: rowChildren,
    );
  }
}
