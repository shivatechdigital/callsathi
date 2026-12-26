import 'package:flutter/material.dart';

import '../models/call_record.dart';
import '../widgets/app_widgets.dart';

class ActivityScreen extends StatefulWidget {
  const ActivityScreen({
    required this.onOpenCall,
    required this.onOpenPaywall,
    super.key,
  });

  final ValueChanged<CallRecord> onOpenCall;
  final VoidCallback onOpenPaywall;

  @override
  State<ActivityScreen> createState() => _ActivityScreenState();
}

class _ActivityScreenState extends State<ActivityScreen> {
  String _filter = 'All';

  @override
  Widget build(BuildContext context) {
    final calls = demoCalls.where((call) {
      if (_filter == 'Unknown') return call.isUnknown;
      if (_filter == 'Contacts') return !call.isUnknown;
      return true;
    }).toList();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('CALL ACTIVITY', style: _eyebrowStyle),
            const SizedBox(height: 8),
            Text(
              'Your conversations',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 10),
            const Text(
              'A clear little recap of the calls in your day.',
              style: TextStyle(color: mutedText, fontSize: 14),
            ),
            const SizedBox(height: 20),
            const DemoNotice(),
            const SizedBox(height: 19),
            Wrap(
              spacing: 8,
              children: [
                for (final filter in ['All', 'Unknown', 'Contacts'])
                  ChoiceChip(
                    label: Text(filter),
                    selected: _filter == filter,
                    onSelected: (_) => setState(() => _filter = filter),
                    selectedColor: const Color(0xFF49417C),
                    side: BorderSide(
                      color: _filter == filter
                          ? const Color(0xFF8B7CFF)
                          : Colors.white.withValues(alpha: 0.08),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Card(
              clipBehavior: Clip.antiAlias,
              child: Column(
                children: [
                  for (var index = 0; index < calls.length; index++) ...[
                    CallListTile(
                      call: calls[index],
                      onTap: () => widget.onOpenCall(calls[index]),
                    ),
                    if (index < calls.length - 1)
                      Divider(
                        height: 1,
                        indent: 74,
                        color: Colors.white.withValues(alpha: 0.06),
                      ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 20),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    const Icon(
                      Icons.lock_outline_rounded,
                      color: Color(0xFFC6BDFF),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        'Full transcripts and audio playback are Plus features.',
                        style: TextStyle(fontSize: 13, height: 1.4),
                      ),
                    ),
                    TextButton(
                      onPressed: widget.onOpenPaywall,
                      child: const Text('View'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Center(
              child: Text(
                'Demo conversations only — no real calls are stored.',
                style: TextStyle(color: mutedText, fontSize: 11),
                textAlign: TextAlign.center,
              ),
            ),
          ],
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
