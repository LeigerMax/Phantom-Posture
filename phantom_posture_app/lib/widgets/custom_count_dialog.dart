import 'package:flutter/material.dart';
import '../core/storage/local_storage.dart';

/// Dialog de configuration du nombre personnalisé de notifications
class CustomCountDialog extends StatefulWidget {
  const CustomCountDialog({super.key});

  @override
  State<CustomCountDialog> createState() => _CustomCountDialogState();
}

class _CustomCountDialogState extends State<CustomCountDialog> {
  int _count = 5;

  @override
  void initState() {
    super.initState();
    _loadCount();
  }

  Future<void> _loadCount() async {
    final count = await LocalStorage.loadCustomNotificationCount();
    setState(() => _count = count);
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return AlertDialog(
      title: Row(
        children: [
          Icon(Icons.tune_outlined, color: colorScheme.primary),
          const SizedBox(width: 8),
          const Flexible(
            child: Text('Rythme personnalisé', overflow: TextOverflow.ellipsis),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Combien de rappels par jour souhaites-tu ?',
            style: textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 24),

          // Slider pour choisir le nombre
          Column(
            children: [
              Text(
                '$_count',
                style: textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colorScheme.primary,
                ),
              ),
              Text(
                _count == 1 ? 'rappel / jour' : 'rappels / jour',
                style: textTheme.bodySmall?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              Slider(
                value: _count.toDouble(),
                min: 1,
                max: 15,
                divisions: 14,
                label: '$_count',
                onChanged: (value) {
                  setState(() => _count = value.round());
                },
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '1',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                  Text(
                    '15',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Info box
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colorScheme.secondaryContainer.withOpacity(0.3),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: colorScheme.secondary.withOpacity(0.2)),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.info_outline,
                  color: colorScheme.secondary,
                  size: 16,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Recommandé : 3-9 rappels',
                    style: textTheme.bodySmall?.copyWith(
                      color: colorScheme.onSecondaryContainer,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('Annuler'),
        ),
        FilledButton(
          onPressed: () => Navigator.pop(context, _count),
          child: const Text('Confirmer'),
        ),
      ],
    );
  }
}
