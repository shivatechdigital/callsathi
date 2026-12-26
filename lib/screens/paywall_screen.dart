import 'package:flutter/material.dart';

import '../widgets/app_widgets.dart';

class PaywallScreen extends StatelessWidget {
  const PaywallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Saathi Plus'),
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(23),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF5947A3),
                      Color(0xFF242D57),
                      Color(0xFF1D4D50),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(27),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PremiumPill(),
                    SizedBox(height: 18),
                    Text(
                      'Every call,\nthoughtfully handled.',
                      style: TextStyle(
                        fontSize: 27,
                        height: 1.12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.5,
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'More context after every conversation.',
                      style: TextStyle(color: Color(0xFFD0CEE0), fontSize: 13),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 19),
              const DemoNotice(),
              const SizedBox(height: 22),
              Text(
                'Included with Plus',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 13),
              const _FeatureRow(
                icon: Icons.record_voice_over_outlined,
                title: 'Live call transcripts',
                detail: 'Follow the conversation as it happens.',
              ),
              const _FeatureRow(
                icon: Icons.summarize_outlined,
                title: 'Smart summaries',
                detail: 'Get the who, why and what-next at a glance.',
              ),
              const _FeatureRow(
                icon: Icons.play_circle_outline_rounded,
                title: 'Call recordings',
                detail: 'Replay assistant-handled call segments.',
              ),
              const _FeatureRow(
                icon: Icons.auto_awesome_outlined,
                title: 'More call history',
                detail: 'Keep your conversations and follow-ups together.',
              ),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: const Color(0xFF171A2C),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.08),
                  ),
                ),
                child: const Column(
                  children: [
                    Text(
                      'Membership checkout not connected',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontWeight: FontWeight.w800),
                    ),
                    SizedBox(height: 7),
                    Text(
                      'This build will not charge you. Plan pricing and Google Play / Apple billing need to be configured before subscriptions can be purchased.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: mutedText,
                        fontSize: 12,
                        height: 1.45,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Preview only'),
                    content: const Text(
                      'Subscriptions are not connected in this prototype. No payment has been taken.',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('Got it'),
                      ),
                    ],
                  ),
                ),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF8072F4),
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 53),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(17),
                  ),
                ),
                child: const Text(
                  'Preview membership',
                  style: TextStyle(fontWeight: FontWeight.w800),
                ),
              ),
              const SizedBox(height: 12),
              const Center(
                child: Text(
                  'Pricing will be set before real billing is enabled.',
                  style: TextStyle(color: mutedText, fontSize: 11),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FeatureRow extends StatelessWidget {
  const _FeatureRow({
    required this.icon,
    required this.title,
    required this.detail,
  });

  final IconData icon;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: const Color(0xFF282443),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: const Color(0xFFC6BDFF), size: 21),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 3),
                Text(
                  detail,
                  style: const TextStyle(color: mutedText, fontSize: 12),
                ),
              ],
            ),
          ),
          const Icon(Icons.lock_outline_rounded, color: mutedText, size: 17),
        ],
      ),
    );
  }
}
