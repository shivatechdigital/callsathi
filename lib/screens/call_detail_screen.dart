import 'package:flutter/material.dart';

import '../models/call_record.dart';
import '../widgets/app_widgets.dart';
import 'paywall_screen.dart';

class CallDetailScreen extends StatelessWidget {
  const CallDetailScreen({required this.call, super.key});

  final CallRecord call;

  void _showPaywall(BuildContext context) {
    Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const PaywallScreen()));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Call details'),
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const DemoNotice(),
              const SizedBox(height: 22),
              Center(
                child: Column(
                  children: [
                    CallAvatar(
                      initials: call.initials,
                      tint: call.tint,
                      size: 76,
                    ),
                    const SizedBox(height: 13),
                    Text(
                      call.name,
                      style: Theme.of(context).textTheme.titleLarge,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 5),
                    Text(call.number, style: const TextStyle(color: mutedText)),
                    const SizedBox(height: 13),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: call.tint.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Text(
                        call.reason,
                        style: TextStyle(
                          color: call.tint,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(
                            Icons.auto_awesome_rounded,
                            color: mint,
                            size: 18,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'AI summary',
                            style: TextStyle(fontWeight: FontWeight.w800),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(
                        call.summary,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(height: 14),
                      Text(
                        '${call.time}  ·  ${call.duration}',
                        style: const TextStyle(color: mutedText, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Text(
                'Conversation',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 11),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(17),
                  child: Column(
                    children: [
                      const _TranscriptBubble(
                        speaker: 'SAATHI',
                        text:
                            'Hello! I’m answering on their behalf. How can I help?',
                        isAssistant: true,
                      ),
                      const SizedBox(height: 10),
                      const _TranscriptBubble(
                        speaker: 'CALLER',
                        text:
                            'I’m calling with an update. Could you let them know?',
                        isAssistant: false,
                      ),
                      const SizedBox(height: 15),
                      OutlinedButton.icon(
                        onPressed: () => _showPaywall(context),
                        icon: const Icon(Icons.lock_outline_rounded, size: 17),
                        label: const Text('Unlock full transcript'),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 48),
                          foregroundColor: const Color(0xFFD0C8FF),
                          side: const BorderSide(color: Color(0xFF62569D)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 13),
              Card(
                child: ListTile(
                  leading: const Icon(
                    Icons.play_circle_outline_rounded,
                    color: mint,
                  ),
                  title: const Text('Call recording'),
                  subtitle: const Text(
                    'Audio playback is a Plus preview feature',
                  ),
                  trailing: const Icon(Icons.lock_outline_rounded, size: 18),
                  onTap: () => _showPaywall(context),
                ),
              ),
              const SizedBox(height: 12),
              const Center(
                child: Text(
                  'Example content for preview only.',
                  style: TextStyle(color: mutedText, fontSize: 11),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TranscriptBubble extends StatelessWidget {
  const _TranscriptBubble({
    required this.speaker,
    required this.text,
    required this.isAssistant,
  });

  final String speaker;
  final String text;
  final bool isAssistant;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isAssistant ? Alignment.centerLeft : Alignment.centerRight,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 285),
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: isAssistant
              ? const Color(0xFF20263B)
              : const Color(0xFF2C2850),
          borderRadius: BorderRadius.circular(17),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              speaker,
              style: TextStyle(
                color: isAssistant ? mint : const Color(0xFFC7BDFF),
                fontSize: 9,
                letterSpacing: 1,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 6),
            Text(text, style: const TextStyle(fontSize: 13, height: 1.4)),
          ],
        ),
      ),
    );
  }
}
