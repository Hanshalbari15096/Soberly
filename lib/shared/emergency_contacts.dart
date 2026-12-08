import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/i18n/generated/app_localizations.dart';
import '../core/prefs.dart';

/// A person the user trusts enough to call in a crisis.
@immutable
class EmergencyContact {
  const EmergencyContact({
    required this.name,
    required this.phone,
    this.relation = '',
  });

  factory EmergencyContact.fromJson(Map<String, dynamic> json) =>
      EmergencyContact(
        name: json['name'] as String? ?? '',
        phone: json['phone'] as String? ?? '',
        relation: json['relation'] as String? ?? '',
      );

  final String name;
  final String phone;
  final String relation;

  Map<String, dynamic> toJson() => {
        'name': name,
        'phone': phone,
        'relation': relation,
      };
}

/// Trusted contacts shown on the SOS screen, in Settings and in the Mitr
/// crisis modal.
///
/// Stored as JSON in [SharedPreferences]: the data never leaves the device,
/// and a crisis contact that vanished on restart would defeat the purpose.
final emergencyContactsProvider = StateProvider<List<EmergencyContact>>((ref) {
  final raw = ref.read(sharedPreferencesProvider).getString(
        PrefKeys.emergencyContacts,
      );
  if (raw == null || raw.isEmpty) return const [];
  try {
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((e) => EmergencyContact.fromJson(Map<String, dynamic>.from(e as Map)))
        .where((c) => c.name.isNotEmpty && c.phone.isNotEmpty)
        .toList();
  } on FormatException {
    // Corrupt entry: fall back to an empty list rather than crashing SOS.
    return const [];
  }
});

/// Replaces the contact list and writes it to disk.
Future<void> setEmergencyContacts(
  WidgetRef ref,
  List<EmergencyContact> contacts,
) async {
  ref.read(emergencyContactsProvider.notifier).state = contacts;
  await ref.read(sharedPreferencesProvider).setString(
        PrefKeys.emergencyContacts,
        jsonEncode(contacts.map((c) => c.toJson()).toList()),
      );
}

/// Prompts for a name and phone number and appends the result to
/// [emergencyContactsProvider]. Shared by SOS, Settings and the Mitr crisis
/// modal so every surface leads to the same place.
Future<void> showAddEmergencyContactDialog(
  BuildContext context,
  WidgetRef ref,
) async {
  final l10n = AppLocalizations.of(context)!;
  final messenger = ScaffoldMessenger.of(context);

  final added = await showDialog<EmergencyContact>(
    context: context,
    builder: (_) => const _AddContactDialog(),
  );

  if (added == null) return;
  unawaited(
    setEmergencyContacts(ref, [...ref.read(emergencyContactsProvider), added]),
  );
  messenger.showSnackBar(SnackBar(content: Text(l10n.contactAdded)));
}

/// Owns its [TextEditingController]s so they are disposed with the route, not
/// while the close animation is still painting them.
class _AddContactDialog extends StatefulWidget {
  const _AddContactDialog();

  @override
  State<_AddContactDialog> createState() => _AddContactDialogState();
}

class _AddContactDialogState extends State<_AddContactDialog> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _submit() {
    final name = _nameController.text.trim();
    final phone = _phoneController.text.trim();
    if (name.isEmpty || phone.isEmpty) return;
    Navigator.of(context).pop(EmergencyContact(name: name, phone: phone));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AlertDialog(
      title: Text(l10n.settingsAddContact),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _nameController,
            autofocus: true,
            textCapitalization: TextCapitalization.words,
            decoration: InputDecoration(labelText: l10n.contactName),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _phoneController,
            keyboardType: TextInputType.phone,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
            decoration: InputDecoration(labelText: l10n.contactPhone),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(l10n.cancel),
        ),
        FilledButton(
          onPressed: _submit,
          child: Text(l10n.add),
        ),
      ],
    );
  }
}
