import 'package:flutter/material.dart';

/// DEMO corporate content. Replace with AXORA's real story, figures and
/// services before launch – none of the figures below are verified facts.

@immutable
class InfoItem {
  const InfoItem({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}

@immutable
class Milestone {
  const Milestone(this.year, this.title, this.description);

  final String year;
  final String title;
  final String description;
}

@immutable
class StatItem {
  const StatItem(this.value, this.label);

  final String value;
  final String label;
}

class CompanyContent {
  CompanyContent._();

  static const String heroHeadline = 'Machinery that\nmoves industry';
  static const String heroDescription =
      'supplies bar bending, concrete and compaction machinery – backed by '
      'technical expertise, genuine spare parts and responsive after-sales '
      'support.';

  static const String aboutIntro =
      'AXORA Machinery Trading LLC is an industrial equipment trading company '
      'serving contractors, manufacturers and project owners. We source '
      'proven machinery from trusted manufacturers, match it to the job, and '
      'stand behind it with maintenance, spare parts and on-site support.';

  static const String aboutLong =
      'From a single excavator for a growing contractor to a complete '
      'equipment package for a major infrastructure project, our team works '
      'as an extension of yours. We take the time to understand your '
      'application, budget and timeline, then recommend equipment that will '
      'deliver the lowest total cost of ownership – not just the lowest '
      'price on day one.';

  static const String mission =
      'To keep our customers working by supplying reliable machinery, honest '
      'advice and fast, professional support at every stage of the equipment '
      'life cycle.';

  /// [mission] worded to follow "Our mission: " in running text.
  static const String missionInline =
      'to keep our customers working by supplying reliable machinery, honest '
      'advice and fast, professional support at every stage of the equipment '
      'life cycle.';

  static const String vision =
      'To be the most trusted machinery partner for construction and '
      'industry in the region – known for quality equipment, technical '
      'depth and long-term relationships.';

  static const List<StatItem> stats = [
    StatItem('15+', 'Years of industry experience'),
    StatItem('3', 'Product divisions'),
    StatItem('500+', 'Machines delivered'),
    StatItem('24/7', 'Breakdown support line'),
  ];

  static const List<InfoItem> whyChooseUs = [
    InfoItem(
      icon: Icons.verified_outlined,
      title: 'Quality Products',
      description:
          'Machinery from proven manufacturers, inspected and prepared '
          'before every delivery.',
    ),
    InfoItem(
      icon: Icons.support_agent_outlined,
      title: 'Professional Support',
      description:
          'Application engineers who help you choose the right machine '
          'and configuration.',
    ),
    InfoItem(
      icon: Icons.handyman_outlined,
      title: 'Reliable Service',
      description:
          'Planned maintenance, genuine spare parts and fast breakdown '
          'response to minimise downtime.',
    ),
    InfoItem(
      icon: Icons.workspace_premium_outlined,
      title: 'Industry Experience',
      description:
          'Years of hands-on experience across construction, '
          'infrastructure and manufacturing projects.',
    ),
  ];

  static const List<Milestone> history = [
    Milestone(
      '2010',
      'Founded',
      'Started as a construction equipment trader supplying local '
          'contractors.',
    ),
    Milestone(
      '2014',
      'Concrete division',
      'Added transit mixers, self-loading mixers and concrete pumps.',
    ),
    Milestone(
      '2018',
      'Service centre',
      'Opened a dedicated workshop and spare parts warehouse.',
    ),
    Milestone(
      '2022',
      'Industrial & power',
      'Expanded into fabrication machinery, generators and compressors.',
    ),
    Milestone(
      '2026',
      'AXORA today',
      'Three product divisions serving construction and industry.',
    ),
  ];

  static const List<InfoItem> coreValues = [
    InfoItem(
      icon: Icons.handshake_outlined,
      title: 'Integrity',
      description: 'Honest advice and transparent dealings, every time.',
    ),
    InfoItem(
      icon: Icons.health_and_safety_outlined,
      title: 'Safety',
      description: 'Safe machines, safe sites and safe working practices.',
    ),
    InfoItem(
      icon: Icons.precision_manufacturing_outlined,
      title: 'Quality',
      description: 'We only supply equipment we would run ourselves.',
    ),
    InfoItem(
      icon: Icons.groups_outlined,
      title: 'Partnership',
      description: 'Long-term relationships over one-off transactions.',
    ),
  ];

  static const List<InfoItem> strengths = [
    InfoItem(
      icon: Icons.inventory_2_outlined,
      title: 'Ready stock',
      description: 'Popular models held in stock for fast delivery.',
    ),
    InfoItem(
      icon: Icons.engineering_outlined,
      title: 'Technical team',
      description: 'Factory-trained technicians for installation and repair.',
    ),
    InfoItem(
      icon: Icons.local_shipping_outlined,
      title: 'Logistics',
      description: 'Transport, delivery and commissioning coordinated for you.',
    ),
  ];

  static const List<InfoItem> services = [
    InfoItem(
      icon: Icons.support_outlined,
      title: 'Product Support',
      description:
          'Pre-sales consultation, machine selection, delivery, '
          'commissioning and operator familiarisation so your equipment is '
          'productive from day one.',
    ),
    InfoItem(
      icon: Icons.build_outlined,
      title: 'Maintenance',
      description:
          'Scheduled preventive maintenance plans and annual maintenance '
          'contracts carried out by trained technicians, on site or in our '
          'workshop.',
    ),
    InfoItem(
      icon: Icons.engineering_outlined,
      title: 'Technical Assistance',
      description:
          'Troubleshooting, diagnostics and repairs for hydraulic, electrical '
          'and engine systems, with remote guidance when you need answers '
          'fast.',
    ),
    InfoItem(
      icon: Icons.settings_outlined,
      title: 'Spare Parts',
      description:
          'Genuine and quality-approved spare parts, filters, wear parts and '
          'consumables, with fast dispatch from our parts warehouse.',
    ),
    InfoItem(
      icon: Icons.headset_mic_outlined,
      title: 'Customer Support',
      description:
          'A single point of contact for enquiries, quotations, warranty '
          'claims and breakdown calls – reachable by phone, email and '
          'WhatsApp.',
    ),
  ];
}
