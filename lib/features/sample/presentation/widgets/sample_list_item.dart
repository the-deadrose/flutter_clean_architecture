import 'package:flutter/material.dart';
import '../../domain/entities/sample_entity.dart';
import '../../../../core/utils/date_formatter.dart';

class SampleListItem extends StatelessWidget {
  final SampleEntity entity;

  const SampleListItem({super.key, required this.entity});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        title: Text(entity.title, style: theme.textTheme.titleMedium),
        subtitle: Text(entity.description, style: theme.textTheme.bodyMedium),
        trailing: Text(
          formatDate(entity.createdAt),
          style: theme.textTheme.labelSmall,
        ),
      ),
    );
  }
}