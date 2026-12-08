import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../app/theme/theme.dart';
import '../../../../shared/widgets/clay_widgets.dart';
import '../../../../core/i18n/generated/app_localizations.dart';
import '../../../../core/data/data_loader.dart';

/// De-addiction centres bundled with the app.
///
/// The list ships inside the APK, so it opens with no network. Nothing here
/// claims to be a live directory: every card says it is a bundled listing, and
/// the footnote asks the user to call ahead. A "verified" badge appears only
/// when the data itself carries a `verified: true` marker.
class LocatorScreen extends ConsumerStatefulWidget {
  const LocatorScreen({super.key});

  @override
  ConsumerState<LocatorScreen> createState() => _LocatorScreenState();
}

class _LocatorScreenState extends ConsumerState<LocatorScreen> {
  List<dynamic> _centres = [];
  String _selectedState = 'All';
  String _selectedType = 'All';
  String _query = '';
  final DataLoader _loader = DataLoader();

  @override
  void initState() {
    super.initState();
    _loadCentres();
  }

  Future<void> _loadCentres() async {
    final data = await _loader.loadObject(
      'assets/data/centres.json',
      fallback: {'centres': []},
    );
    if (mounted) {
      setState(() {
        _centres = (data['centres'] as List?) ?? [];
      });
    }
  }

  List<String> get _states {
    final set = <String>{'All'};
    for (final c in _centres) {
      final state = c['state'] as String? ?? '';
      if (state.isNotEmpty) set.add(state);
    }
    return set.toList();
  }

  List<String> get _types {
    final set = <String>{'All'};
    for (final c in _centres) {
      final type = c['type'] as String? ?? '';
      if (type.isNotEmpty) set.add(type);
    }
    return set.toList();
  }

  /// State + facility type + free text. The query matches the name, the address
  /// (which contains the city) and the state, in either language, because a
  /// user may type a city name they saw in the address.
  List<dynamic> get _filtered {
    final query = _query.trim().toLowerCase();
    return _centres.where((c) {
      if (_selectedState != 'All' && c['state'] != _selectedState) {
        return false;
      }
      if (_selectedType != 'All' && c['type'] != _selectedType) {
        return false;
      }
      if (query.isEmpty) return true;
      final haystack = [
        c['name_en'],
        c['name_hi'],
        c['address_en'],
        c['address_hi'],
        c['state'],
      ].whereType<String>().join(' ').toLowerCase();
      return haystack.contains(query);
    }).toList();
  }

  Future<void> _dial(String number) async {
    final uri = Uri.parse('tel:$number');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  /// Opens the address in the platform maps app. Falls back to a snackbar when
  /// no maps app is installed (the app must stay usable fully offline).
  Future<void> _openDirections(String address) async {
    final uri = Uri.https('www.google.com', '/maps/search/', {
      'api': '1',
      'query': address,
    });
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
      return;
    }
    if (!mounted) return;
    final l10n = AppLocalizations.of(context)!;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(l10n.locatorNoMaps(address))),
    );
  }

  String _typeLabel(AppLocalizations l10n, String type) => switch (type) {
        'All' => l10n.locatorTypeAll,
        'Government' => l10n.locatorTypeGovernment,
        'Private' => l10n.locatorTypePrivate,
        'NGO' => l10n.locatorTypeNgo,
        _ => type.isEmpty ? l10n.locatorTypeOther : type,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l10n = AppLocalizations.of(context)!;
    final results = _filtered;

    return Scaffold(
      appBar: AppBar(
        leading: ClayButton(
          icon: const Icon(Icons.arrow_back_rounded, size: 20),
          semanticLabel: l10n.backLabel,
          onPressed: () => context.pop(),
          variant: ClayButtonVariant.ghost,
          size: ClayButtonSize.small,
          padding: const EdgeInsets.all(8),
          child: const SizedBox.shrink(),
        ),
        title: Text(l10n.centresTitle),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: ClayButton(
              onPressed: () => context.push('/sos'),
              variant: ClayButtonVariant.sos,
              size: ClayButtonSize.small,
              child: Text(l10n.sosShort),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 8),
              child: TextField(
                onChanged: (value) => setState(() => _query = value),
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: l10n.locatorSearchHint,
                  prefixIcon: const Icon(Icons.search_rounded, size: 20),
                  isDense: true,
                ),
              ),
            ),
            SizedBox(
              height: 46,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  for (final type in _types) ...[
                    ClayChip(
                      label: _typeLabel(l10n, type),
                      selected: type == _selectedType,
                      onSelected: (_) => setState(() => _selectedType = type),
                    ),
                    const SizedBox(width: 8),
                  ],
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
              child: Row(
                children: [
                  Expanded(
                    child: ClayButton(
                      icon: const Icon(Icons.filter_list_rounded, size: 18),
                      onPressed: () => _showStatePicker(),
                      variant: ClayButtonVariant.outline,
                      size: ClayButtonSize.medium,
                      isFullWidth: true,
                      child: Text(
                        _selectedState == 'All'
                            ? l10n.allStates
                            : _selectedState,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 0, 22, 6),
              child: Text(
                l10n.locatorResults(results.length),
                style: theme.textTheme.labelSmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.4,
                ),
              ),
            ),
            if (results.isEmpty)
              Expanded(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.search_off_rounded,
                          size: 34,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.35),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          l10n.locatorNoMatch,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                  itemCount: results.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final c = results[index];
                    return _CentreCard(
                      centre: c,
                      l10n: l10n,
                      theme: theme,
                      onCall: _dial,
                      onDirections: _openDirections,
                    );
                  },
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 4, 22, 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    size: 14,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      l10n.locatorNote,
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurface.withValues(
                          alpha: 0.55,
                        ),
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showStatePicker() {
    final states = _states;
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return ClayCard(
          margin: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                l10n.filterState,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: states.map((s) {
                  final selected = s == _selectedState;
                  return ChoiceChip(
                    label: Text(s == 'All' ? l10n.allStates : s),
                    selected: selected,
                    onSelected: (_) => setState(() {
                      _selectedState = s;
                      Navigator.pop(context);
                    }),
                    selectedColor: Theme.of(context).colorScheme.primary,
                    labelStyle: TextStyle(
                      color: selected
                          ? Theme.of(context).colorScheme.onPrimary
                          : Theme.of(context).colorScheme.primary,
                      fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                    ),
                    backgroundColor:
                        Theme.of(context).colorScheme.primaryContainer,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(ClayTokens.radiusFull),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }
}

class _CentreCard extends StatelessWidget {
  const _CentreCard({
    required this.centre,
    required this.l10n,
    required this.theme,
    required this.onCall,
    required this.onDirections,
  });

  final Map<String, dynamic> centre;
  final AppLocalizations l10n;
  final ThemeData theme;
  final Future<void> Function(String) onCall;
  final Future<void> Function(String) onDirections;

  @override
  Widget build(BuildContext context) {
    final name = (l10n.localeName == 'hi'
            ? centre['name_hi']
            : centre['name_en']) as String? ??
        centre['name_en'] as String? ??
        'Centre';
    final address = (l10n.localeName == 'hi'
            ? centre['address_hi']
            : centre['address_en']) as String? ??
        centre['address_en'] as String? ??
        '';
    final phone = centre['phone'] as String? ?? '';
    final type = centre['type'] as String? ?? '';
    final state = centre['state'] as String? ?? '';
    final verified = centre['verified'] == true;

    return ClayCard(
      depth: ClayDepth.level1,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClayAvatar(
                radius: 24,
                backgroundColor: theme.colorScheme.primaryContainer,
                child: Icon(
                  Icons.local_hospital_rounded,
                  size: 20,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        _Badge(
                          label: verified
                              ? l10n.locatorVerified
                              : l10n.locatorDirectory,
                          icon: verified
                              ? Icons.verified_rounded
                              : Icons.inventory_2_outlined,
                          colour: verified
                              ? theme.colorScheme.primary
                              : theme.colorScheme.onSurface
                                  .withValues(alpha: 0.55),
                        ),
                        if (type.isNotEmpty)
                          _Badge(
                            label: type,
                            icon: Icons.apartment_rounded,
                            colour: theme.colorScheme.primary
                                .withValues(alpha: 0.85),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (address.isNotEmpty) ...[
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 1),
                  child: Icon(
                    Icons.location_on_rounded,
                    size: 14,
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                  ),
                ),
                const SizedBox(width: 4),
                Expanded(
                  child: Text(
                    address,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface.withValues(alpha: 0.6),
                    ),
                  ),
                ),
              ],
            ),
          ],
          if (state.isNotEmpty) ...[
            const SizedBox(height: 4),
            Row(
              children: [
                Icon(
                  Icons.map_rounded,
                  size: 14,
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                ),
                const SizedBox(width: 4),
                Text(
                  state,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ClayButton(
                  icon: const Icon(Icons.call_rounded, size: 18),
                  onPressed: phone.isNotEmpty ? () => onCall(phone) : null,
                  variant: ClayButtonVariant.primary,
                  size: ClayButtonSize.small,
                  isFullWidth: true,
                  child: Text(l10n.callButton),
                ),
              ),
              const SizedBox(width: 12),
              ClayButton(
                icon: const Icon(Icons.directions_rounded, size: 18),
                onPressed: address.isEmpty ? null : () => onDirections(address),
                variant: ClayButtonVariant.outline,
                size: ClayButtonSize.small,
                child: Text(l10n.directionsButton),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Small outlined label used for the listing/verification and facility type.
class _Badge extends StatelessWidget {
  const _Badge({
    required this.label,
    required this.icon,
    required this.colour,
  });

  final String label;
  final IconData icon;
  final Color colour;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
      decoration: BoxDecoration(
        color: colour.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(ClayTokens.radiusFull),
        border: Border.all(color: colour.withValues(alpha: 0.28), width: 0.8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: colour),
          const SizedBox(width: 3),
          Text(
            label,
            style: TextStyle(
              fontSize: 10.5,
              height: 1.2,
              fontWeight: FontWeight.w600,
              color: colour,
            ),
          ),
        ],
      ),
    );
  }
}
