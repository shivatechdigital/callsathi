import 'package:flutter/material.dart';

import '../models/call_record.dart';
import '../widgets/app_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    required this.assistantEnabled,
    required this.onAssistantChanged,
    required this.onOpenCall,
    required this.onOpenPaywall,
    super.key,
  });

  final bool assistantEnabled;
  final ValueChanged<bool> onAssistantChanged;
  final ValueChanged<CallRecord> onOpenCall;
  final VoidCallback onOpenPaywall;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 26),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _TopBar(onOpenPaywall: onOpenPaywall),
            const SizedBox(height: 28),
            const Text(
              'YOUR CALLS,\nA LITTLE LIGHTER.',
              style: TextStyle(
                color: Color(0xFFA6A2FF),
                fontSize: 11,
                letterSpacing: 1.6,
                fontWeight: FontWeight.w800,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Make space for\nwhat matters.',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 12),
            Text(
              'Let your AI assistant handle the first hello.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            const DemoNotice(),
            const SizedBox(height: 18),
            _AssistantCard(
              enabled: assistantEnabled,
              onChanged: onAssistantChanged,
            ),
            const SizedBox(height: 20),
            const Row(
              children: [
                Expanded(
                  child: _StatCard(
                    icon: Icons.call_received_rounded,
                    value: '12',
                    label: 'Calls screened',
                    tint: mint,
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _StatCard(
                    icon: Icons.schedule_rounded,
                    value: '34 min',
                    label: 'Time saved',
                    tint: Color(0xFFB5A6FF),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 26),
            _PlusBanner(onTap: onOpenPaywall),
            const SizedBox(height: 24),
            SectionHeading(
              title: 'Recent calls',
              actionLabel: 'See all',
              onAction: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Open Calls from the bottom navigation.'),
                  ),
                );
              },
            ),
            const SizedBox(height: 8),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  for (var index = 0; index < 3; index++) ...[
                    CallListTile(
                      call: demoCalls[index],
                      onTap: () => onOpenCall(demoCalls[index]),
                    ),
                    if (index < 2)
                      Divider(
                        height: 1,
                        indent: 74,
                        color: Colors.white.withValues(alpha: 0.06),
                      ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 12),
            Center(
              child: Text(
                'Sample calls shown for preview',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.4),
                  fontSize: 11,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({required this.onOpenPaywall});

  final VoidCallback onOpenPaywall;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF76E5C1), Color(0xFF7A6EFF)],
            ),
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(Icons.graphic_eq_rounded, color: Color(0xFF101326)),
        ),
        const SizedBox(width: 10),
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'CALL SAATHI',
              style: TextStyle(
                fontWeight: FontWeight.w900,
                letterSpacing: 1,
                fontSize: 13,
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Your call companion',
              style: TextStyle(color: mutedText, fontSize: 11),
            ),
          ],
        ),
        const Spacer(),
        IconButton(
          onPressed: onOpenPaywall,
          tooltip: 'Explore Plus',
          style: IconButton.styleFrom(
            backgroundColor: const Color(0xFF1A1D31),
            foregroundColor: const Color(0xFFC4BBFF),
          ),
          icon: const Icon(Icons.auto_awesome_rounded, size: 20),
        ),
      ],
    );
  }
}

class _AssistantCard extends StatelessWidget {
  const _AssistantCard({required this.enabled, required this.onChanged});

  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1C685D), Color(0xFF244C62), Color(0xFF252E58)],
        ),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: Colors.white.withValues(alpha: 0.13)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 43,
                height: 43,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: const Icon(Icons.graphic_eq_rounded, color: mint),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Assistant preview',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      enabled ? 'Ready to be connected' : 'Preview paused',
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.7),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              Switch.adaptive(
                value: enabled,
                onChanged: onChanged,
                activeTrackColor: mint,
              ),
            ],
          ),
          const SizedBox(height: 19),
          const Divider(color: Color(0x33FFFFFF), height: 1),
          const SizedBox(height: 15),
          Row(
            children: [
              const Icon(Icons.info_outline_rounded, size: 16, color: mint),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Connect call routing to handle real calls.',
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.78),
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.tint,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF171A2C),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 19, color: tint),
          const SizedBox(height: 12),
          Text(
            value,
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 3),
          Text(label, style: const TextStyle(color: mutedText, fontSize: 11)),
        ],
      ),
    );
  }
}

class _PlusBanner extends StatelessWidget {
  const _PlusBanner({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF32285C), Color(0xFF222A4A)],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFF7464C9).withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: const Color(0xFF8575FF).withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.auto_awesome_rounded,
              color: Color(0xFFD0C9FF),
            ),
          ),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Meet Saathi Plus',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 4),
                Text(
                  'Transcripts, recordings & more',
                  style: TextStyle(color: Color(0xFFB9B5D3), fontSize: 11),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onTap,
            tooltip: 'Explore Plus',
            style: IconButton.styleFrom(
              backgroundColor: const Color(0xFF8372F5),
              foregroundColor: Colors.white,
            ),
            icon: const Icon(Icons.arrow_forward_rounded, size: 19),
          ),
        ],
      ),
    );
  }
}
