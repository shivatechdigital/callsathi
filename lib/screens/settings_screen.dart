import 'package:flutter/material.dart';

import '../widgets/app_widgets.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({required this.onOpenPaywall, super.key});

  final VoidCallback onOpenPaywall;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _unknownCalls = true;
  bool _savedContacts = false;
  bool _promotionalCalls = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('MAKE IT YOURS', style: _eyebrowStyle),
            const SizedBox(height: 8),
            Text('Settings', style: Theme.of(context).textTheme.headlineMedium),
            const SizedBox(height: 11),
            const DemoNotice(),
            const SizedBox(height: 20),
            Card(
              child: ListTile(
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 17,
                  vertical: 7,
                ),
                leading: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: const Color(0xFF332C5E),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Icon(
                    Icons.auto_awesome_rounded,
                    color: Color(0xFFC6BDFF),
                  ),
                ),
                title: const Text(
                  'Saathi Plus',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                subtitle: const Text('Unlock transcripts, recordings & more'),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: widget.onOpenPaywall,
              ),
            ),
            const SizedBox(height: 23),
            Text(
              'Call preferences',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            Card(
              child: Column(
                children: [
                  SwitchListTile.adaptive(
                    value: _unknownCalls,
                    onChanged: (value) => setState(() => _unknownCalls = value),
                    activeTrackColor: mint,
                    title: const Text('Unknown numbers'),
                    subtitle: const Text('Choose which calls to screen'),
                  ),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  SwitchListTile.adaptive(
                    value: _savedContacts,
                    onChanged: (value) =>
                        setState(() => _savedContacts = value),
                    activeTrackColor: mint,
                    title: const Text('Saved contacts'),
                    subtitle: const Text(
                      'Allow assistant for selected contacts',
                    ),
                  ),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  SwitchListTile.adaptive(
                    value: _promotionalCalls,
                    onChanged: (value) =>
                        setState(() => _promotionalCalls = value),
                    activeTrackColor: mint,
                    title: const Text('Promotional call alerts'),
                    subtitle: const Text(
                      'Flag possible sales and marketing calls',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 23),
            Text('Assistant', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 10),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(
                      Icons.record_voice_over_outlined,
                      color: mint,
                    ),
                    title: const Text('Assistant voice'),
                    subtitle: const Text('Warm · English / Hindi preview'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => _showPreviewMessage(context),
                  ),
                  const Divider(height: 1, indent: 16, endIndent: 16),
                  ListTile(
                    leading: const Icon(
                      Icons.chat_bubble_outline_rounded,
                      color: mint,
                    ),
                    title: const Text('Custom caller message'),
                    subtitle: const Text(
                      'Set how your assistant introduces itself',
                    ),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => _showPreviewMessage(context),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Center(
              child: Text(
                'Preferences are visual previews and are not applied to calls.',
                style: TextStyle(color: mutedText, fontSize: 11),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPreviewMessage(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'Settings will be connected when call services are configured.',
        ),
      ),
    );
  }
}

const _eyebrowStyle = TextStyle(
  color: Color(0xFFA6A2FF),
  fontSize: 11,
  letterSpacing: 1.5,
  fontWeight: FontWeight.w800,
);
