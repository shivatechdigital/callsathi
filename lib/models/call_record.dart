import 'package:flutter/material.dart';

class CallRecord {
  const CallRecord({
    required this.name,
    required this.number,
    required this.reason,
    required this.time,
    required this.duration,
    required this.isUnknown,
    required this.icon,
    required this.tint,
    required this.summary,
  });

  final String name;
  final String number;
  final String reason;
  final String time;
  final String duration;
  final bool isUnknown;
  final IconData icon;
  final Color tint;
  final String summary;

  String get initials {
    final parts = name.split(' ');
    if (parts.length < 2) return name.substring(0, 1).toUpperCase();
    return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
  }
}

const demoCalls = <CallRecord>[
  CallRecord(
    name: 'Aarav Mehta',
    number: '+91 98765 43210',
    reason: 'Delivery update',
    time: '10:42 AM',
    duration: '0:48',
    isUnknown: false,
    icon: Icons.inventory_2_outlined,
    tint: Color(0xFF61DDB7),
    summary:
        'Your package is arriving today between 2 and 4 PM. The caller asked for a landmark near your address.',
  ),
  CallRecord(
    name: 'Unknown caller',
    number: '+91 91234 56780',
    reason: 'Possible sales call',
    time: 'Yesterday',
    duration: '1:12',
    isUnknown: true,
    icon: Icons.campaign_outlined,
    tint: Color(0xFFFFB66D),
    summary:
        'The caller offered a credit card. No action was taken and no personal details were shared.',
  ),
  CallRecord(
    name: 'Dr. Sharma Clinic',
    number: '+91 99887 76655',
    reason: 'Appointment confirmation',
    time: 'Yesterday',
    duration: '0:36',
    isUnknown: false,
    icon: Icons.medical_services_outlined,
    tint: Color(0xFF9C8BFF),
    summary: 'The clinic confirmed your appointment for Friday at 5:30 PM.',
  ),
  CallRecord(
    name: 'Unknown caller',
    number: '+91 90123 45067',
    reason: 'Missed call summary',
    time: 'Mon',
    duration: '0:54',
    isUnknown: true,
    icon: Icons.phone_in_talk_outlined,
    tint: Color(0xFF76A7FF),
    summary:
        'The caller wanted to speak about a work opportunity and asked you to call back.',
  ),
];
