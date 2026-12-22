import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_map_tile_caching/flutter_map_tile_caching.dart';
import 'package:material_ui/material_ui.dart';

import '../map_view.dart';

class Attribution extends StatelessWidget {
  const Attribution({
    super.key,
    required this.urlTemplate,
    required this.mode,
    required this.stores,
    required this.otherStoresStrategy,
  });

  final String urlTemplate;
  final MapViewMode mode;
  final Map<String, BrowseStoreStrategy?> stores;
  final BrowseStoreStrategy? otherStoresStrategy;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: ExpandableAttributionLayer(
        alignment: Alignment.bottomLeft,
        backgroundColor: colorScheme.surface,
        foregroundColor: colorScheme.onSurface,
        adjacentPersistentChild: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            Tooltip(
              message: 'flutter_map',
              child: Image.asset(
                'lib/assets/flutter_map_logo.png',
                package: 'flutter_map',
                height: 24,
              ),
            ),
            Tooltip(
              message: 'flutter_map_tile_caching',
              child: Image.asset('assets/icons/ProjectIcon.png', height: 24),
            ),
            if (mode == MapViewMode.standard)
              IconButton(
                onPressed: () => _showStoreConfiguration(context),
                tooltip: 'Show resolved store configuration',
                icon: const Icon(Icons.bug_report),
              ),
          ],
        ),
        expandedBuilder: (context) => Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('© ${Uri.parse(urlTemplate).host}'),
            const Text(
              'For demonstration purposes only',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Text(
              'Offline mapping made with FMTC',
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
            const Text(
              "Made with 'flutter_map'",
              style: TextStyle(fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _showStoreConfiguration(BuildContext context) => showDialog(
    context: context,
    builder: (context) => AlertDialog.adaptive(
      title: const Text('Resolved store configuration'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            stores.entries.isEmpty
                ? 'No stores set explicitly'
                : stores.entries
                      .map(
                        (e) =>
                            '${e.key}: ${e.value ?? 'Explicitly '
                                    'disabled'}',
                      )
                      .join('\n'),
          ),
          Text(
            otherStoresStrategy == null
                ? 'No other stores in use'
                : 'All unspecified stores: $otherStoresStrategy',
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Understood'),
        ),
      ],
    ),
  );
}
