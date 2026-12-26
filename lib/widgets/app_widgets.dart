import 'package:flutter/material.dart';

import '../models/call_record.dart';

const mint = Color(0xFF72E5C0);
const mutedText = Color(0xFF9297AD);

class SectionHeading extends StatelessWidget {
  const SectionHeading({
    required this.title,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  final String title;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(title, style: Theme.of(context).textTheme.titleLarge),
        if (actionLabel != null)
          TextButton(
            onPressed: onAction,
            style: TextButton.styleFrom(foregroundColor: mint),
            child: Text(actionLabel!),
          ),
      ],
    );
  }
}

class DemoNotice extends StatelessWidget {
  const DemoNotice({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF302815),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF6D5727)),
      ),
      child: const Row(
        children: [
          Icon(Icons.info_outline_rounded, size: 17, color: Color(0xFFFFD47C)),
          SizedBox(width: 9),
          Expanded(
            child: Text(
              'Preview app: calls and payments are not connected yet.',
              style: TextStyle(
                color: Color(0xFFFFDFA1),
                fontSize: 12,
                height: 1.3,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CallAvatar extends StatelessWidget {
  const CallAvatar({
    required this.initials,
    required this.tint,
    this.size = 48,
    super.key,
  });

  final String initials;
  final Color tint;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: tint.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(size * 0.34),
      ),
      child: Text(
        initials,
        style: TextStyle(
          color: tint,
          fontSize: size * 0.29,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class PremiumPill extends StatelessWidget {
  const PremiumPill({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF332C5E),
        borderRadius: BorderRadius.circular(30),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.auto_awesome_rounded, size: 13, color: Color(0xFFC9BEFF)),
          SizedBox(width: 5),
          Text(
            'PLUS',
            style: TextStyle(
              color: Color(0xFFE0DBFF),
              fontSize: 10,
              letterSpacing: 0.8,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }
}

class CallListTile extends StatelessWidget {
  const CallListTile({required this.call, required this.onTap, super.key});

  final CallRecord call;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        child: Row(
          children: [
            CallAvatar(initials: call.initials, tint: call.tint),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    call.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    call.reason,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: mutedText, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  call.time,
                  style: const TextStyle(color: mutedText, fontSize: 11),
                ),
                const SizedBox(height: 6),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 19,
                  color: Colors.white.withValues(alpha: 0.55),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
