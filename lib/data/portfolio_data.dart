import 'package:material_ui/material_ui.dart';

import '../models/about_pillar.dart';
import '../models/education.dart';
import '../models/experience.dart';
import '../models/hero_stat.dart';
import '../models/nav_item.dart';
import '../models/project.dart';
import '../models/skill_category.dart';
import '../models/social_link.dart';
import '../models/training_course.dart';

/// ---------------------------------------------------------------------------
/// CENTRAL PORTFOLIO CONTENT
/// ---------------------------------------------------------------------------
/// Edit this single file to update the text, links, and data shown across the
/// whole app (web, Android, and iOS).
///
/// Values inside [square brackets] are editable placeholders that still need
/// your real information. Example links use `yourusername` / `example.com`.
/// ---------------------------------------------------------------------------
abstract final class PortfolioData {
  // ── Identity ──────────────────────────────────────────────────────────────
  static const String name = 'SOPHANITH YONG';
  // Single-letter monogram shown in the gradient brand square.
  static const String logoLetter = 'S';
  static const String role = 'Telecommunication & Network Engineering Student';
  static const String location = 'Phnom Penh, Cambodia';
  static const String institution = 'Institute of Technology of Cambodia (ITC)';
  static const String institutionShort = 'ITC';
  static const String availability =
      'Open to internships & entry-level opportunities';

  static const String headline =
      'Building my future in Telecommunications, Networking, Security & '
      'Intelligent Technologies.';

  static const String intro =
      'Telecommunication and Network Engineering student at the Institute of '
      'Technology of Cambodia (ITC), with completed training in networking, '
      'cybersecurity fundamentals, and hands-on IT support — plus practical '
      'AI engineering exposure from a three-month internship.';

  /// Short phrases cycled by the hero typewriter line.
  static const List<String> focusAreas = <String>[
    'Networking & Security',
    'IT Support',
    'AI Engineering Exposure',
    'Continuous Learning',
  ];

  // ── Assets ────────────────────────────────────────────────────────────────
  /// Replace the file at this path with your real photo (same file name).
  static const String profileImageAsset = 'assets/images/profile.png';

  /// Replace the file at this path with your real CV (same file name).
  static const String resumeAsset = 'assets/files/SOPHANITH_YONG_Resume.pdf';
  static const String resumeFileName = 'SOPHANITH_YONG_Resume.pdf';

  // ── Contact (example values — update with your real profiles) ─────────────
  static const String email = 'yongsophanith18@gmail.com';
  static const String githubUrl = 'https://github.com/Nxth-67';
  static const String githubLabel = 'github.com/Nxth-67';
  static const String linkedinUrl =
      'https://linkedin.com/in/sophanith-yong-696593411';
  static const String linkedinLabel =
      'linkedin.com/in/sophanith-yong-696593411';
  static const String telegramUrl = 'https://t.me/icinthh';
  static const String telegramLabel = 't.me/icinthh';

  static const List<SocialLink> socialLinks = <SocialLink>[
    SocialLink(
      label: 'Email',
      value: email,
      url: 'mailto:$email',
      icon: Icons.mail_outline_rounded,
    ),
    SocialLink(
      label: 'GitHub',
      value: githubLabel,
      url: githubUrl,
      icon: Icons.code_rounded,
    ),
    SocialLink(
      label: 'LinkedIn',
      value: linkedinLabel,
      url: linkedinUrl,
      icon: Icons.business_center_outlined,
    ),
    SocialLink(
      label: 'Telegram',
      value: telegramLabel,
      url: telegramUrl,
      icon: Icons.send_rounded,
    ),
  ];

  // ── Navigation ────────────────────────────────────────────────────────────
  static const List<NavItem> navItems = <NavItem>[
    NavItem(id: 'home', label: 'Home'),
    NavItem(id: 'about', label: 'About'),
    NavItem(id: 'education', label: 'Education'),
    NavItem(
      id: 'training',
      label: 'Training & Certifications',
      shortLabel: 'Training',
    ),
    NavItem(id: 'skills', label: 'Technical Skills', shortLabel: 'Skills'),
    NavItem(
      id: 'experience',
      label: 'Work Experience',
      shortLabel: 'Experience',
    ),
    NavItem(id: 'projects', label: 'Projects'),
    NavItem(id: 'contact', label: 'Contact'),
  ];

  // ── Hero statistics (honest, editable numbers) ────────────────────────────
  static const List<HeroStat> stats = <HeroStat>[
    HeroStat(value: '3', label: 'Professional Trainings Completed'),
    HeroStat(value: '2', label: 'Work Experiences'),
    HeroStat(value: '3 Months', label: 'AI Engineering Internship'),
    HeroStat(value: '3 Months', label: 'Customer-Facing Experience'),
  ];

  // ── About ─────────────────────────────────────────────────────────────────
  static const List<String> aboutParagraphs = <String>[
    'I am a Telecommunication and Network Engineering student at the Institute '
        'of Technology of Cambodia (ITC) in Phnom Penh, building a strong '
        'foundation in networking, security, and IT support while exploring how '
        'intelligent technologies are applied in real-world settings.',
    'Alongside my studies, I completed a three-month AI Engineering internship '
        'at AI FARM ROBOTIC, where I gained practical exposure to AI engineering '
        'work, technical teamwork, and structured problem-solving. I have also '
        'completed training in Network and Security, Basic Cybersecurity, and '
        'hands-on IT Support.',
    'My experience at Zando Group as a Seller and Cashier strengthened my '
        'communication, customer service, and attention to detail. Together, '
        'these experiences are shaping me into an aspiring engineer who values '
        'technical precision, clear communication, and continuous learning.',
  ];

  static const List<AboutPillar> aboutPillars = <AboutPillar>[
    AboutPillar(
      title: 'Academic Foundation',
      description:
          'Studying Telecommunication and Network Engineering at the Institute '
          'of Technology of Cambodia (ITC).',
      icon: Icons.school_outlined,
    ),
    AboutPillar(
      title: 'Networking & Security Training',
      description:
          'Completed Network and Security training and Basic Cybersecurity, '
          'with foundations in reliable, secure networks.',
      icon: Icons.security_outlined,
    ),
    AboutPillar(
      title: 'Practical IT Support',
      description:
          'Hands-on skills in hardware and software troubleshooting, computer '
          'setup, operating system support, and basic network troubleshooting.',
      icon: Icons.build_outlined,
    ),
    AboutPillar(
      title: 'AI Engineering Exposure',
      description:
          'Three-month internship at AI FARM ROBOTIC, learning how engineering '
          'knowledge is applied in real projects.',
      icon: Icons.memory_outlined,
    ),
    AboutPillar(
      title: 'Customer-Facing Experience',
      description:
          'Communication, sales support, and teamwork developed over three '
          'months at Zando Group, including passing the probation period.',
      icon: Icons.handshake_outlined,
    ),
  ];

  // ── Education ─────────────────────────────────────────────────────────────
  static const Education education = Education(
    institution: 'Institute of Technology of Cambodia (ITC)',
    program: 'Telecommunication and Network Engineering',
    status: 'Currently Studying',
    period: '2023 – Present',
    location: 'Phnom Penh, Cambodia',
    // Sample subjects — replace with your actual ITC course list if needed.
    subjects: <String>[
      'Telecommunication Fundamentals',
      'Computer Networks',
      'Data Communications',
      'Network Security',
      'Wireless Communication',
      'Digital Electronics',
      'Signals & Systems',
      'Network Programming',
      'AI & Robotics Fundamentals',
      'Arduino IDE & Microcontrollers',
      'Mobile Application',
      'Cybersecurity Fundamentals',
    ],
    note:
        'Professional training courses completed outside ITC are listed under '
        'Training & Certifications.',
  );

  // ── Training & Certifications ─────────────────────────────────────────────
  static const List<TrainingCourse> trainings = <TrainingCourse>[
    TrainingCourse(
      title: 'Network and Security',
      description:
          'Completed and graduated from the Network and Security training '
          'course, building a foundation in networking and security concepts.',
      statusLabel: 'Completed & Graduated',
      icon: Icons.lan_outlined,
    ),
    TrainingCourse(
      title: 'Basic Cybersecurity',
      description:
          'Completed basic cybersecurity training, building foundational '
          'knowledge of security awareness, safe practices, and core '
          'cybersecurity concepts.',
      statusLabel: 'Completed',
      icon: Icons.shield_outlined,
    ),
    TrainingCourse(
      title: 'IT Support',
      description:
          'Hands-on practical training in IT support: hardware and software '
          'troubleshooting, computer setup and configuration, operating system '
          'support, and basic network troubleshooting.',
      statusLabel: 'Completed · Practical',
      icon: Icons.support_agent_outlined,
    ),
  ];

  // ── Technical Skills (no fake percentages) ────────────────────────────────
  static const List<SkillCategory> skillCategories = <SkillCategory>[
    SkillCategory(
      title: 'Networking',
      icon: Icons.hub_outlined,
      skills: <String>[
        'TCP/IP',
        'Routing and Switching',
        'Network Fundamentals',
        'IP Addressing and Subnetting',
        'Network Security',
        'Wireless Communication',
      ],
    ),
    SkillCategory(
      title: 'Security & Cybersecurity',
      icon: Icons.security_outlined,
      skills: <String>[
        'Network Security Fundamentals',
        'Basic Cybersecurity',
        'Security Awareness',
        'Basic Security Practices',
      ],
    ),
    SkillCategory(
      title: 'IT Support',
      icon: Icons.build_outlined,
      skills: <String>[
        'Hardware & Software Troubleshooting',
        'Computer Setup & Configuration',
        'Operating System Support',
        'Basic Network Troubleshooting',
        'Technical Support',
      ],
    ),
    SkillCategory(
      title: 'AI & Engineering',
      icon: Icons.memory_outlined,
      skills: <String>['AI Engineering Exposure', 'AI & Robotics Fundamentals'],
    ),
    SkillCategory(
      title: 'Programming & Development',
      icon: Icons.code_rounded,
      skills: <String>[
        'Dart',
        'Flutter',
        'C++',
        'Java',
        'Python',
        'Arduino IDE',
      ],
    ),
    SkillCategory(
      title: 'Tools',
      icon: Icons.construction_outlined,
      skills: <String>[
        'Cisco Packet Tracer',
        'Wireshark',
        'Git & GitHub',
        'Visual Studio Code',
      ],
    ),
  ];

  // ── Work Experience ───────────────────────────────────────────────────────
  // Replace the highlights below with your specific responsibilities, tools,
  // and projects when you are ready.
  static const List<Experience> experiences = <Experience>[
    Experience(
      company: 'AI FARM ROBOTIC',
      role: 'AI Engineering Intern',
      type: 'Internship',
      duration: '3 Months',
      period: '2025-2026',
      icon: Icons.smart_toy_outlined,
      description:
          'Three-month technical internship providing practical exposure to AI '
          'engineering work in a real engineering environment.',
      highlights: <String>[
        'Gained exposure to practical AI applications and engineering workflows.',
        'Worked with a technical team and took part in problem-solving.',
        'Learned how engineering knowledge and fundamentals are applied to '
            'real-world projects.',
      ],
      tags: <String>[
        'AI Engineering Exposure',
        'Technical Teamwork',
        'Problem Solving',
        'Engineering Fundamentals',
      ],
    ),
    Experience(
      company: 'Zando Group',
      role: 'Seller and Cashier',
      type: 'Retail & Customer Service',
      duration: '3 Months',
      period: '2024-2025',
      icon: Icons.storefront_outlined,
      description:
          'Customer-facing retail role developing strong service, communication, '
          'and sales-support skills in a fast-paced environment.',
      milestone: 'Successfully passed the probation period',
      highlights: <String>[
        'Supported customers with product guidance and day-to-day service.',
        'Assisted with sales and handled cash and payment processing accurately.',
        'Collaborated with the team and maintained attention to detail in a '
            'fast-paced store environment.',
      ],
      tags: <String>[
        'Customer Service',
        'Communication',
        'Sales Support',
        'Cash Handling',
        'Teamwork',
      ],
    ),
  ];

  // ── Projects ──────────────────────────────────────────────────────────────
  /// Intentionally empty: no projects are invented. When you add entries here,
  /// the Projects section automatically switches from the "coming soon" state
  /// to a grid of project cards.
  ///
  /// Example entry (uncomment and edit when you have a real project):
  /// ```dart
  /// Project(
  ///   name: 'Campus Network Design Lab',
  ///   description: 'A small network topology designed and simulated for a class assignment.',
  ///   technologies: <String>['Cisco Packet Tracer', 'VLAN', 'Routing'],
  ///   contribution: 'Designed the topology and configured routing and VLANs.',
  ///   imageAsset: 'assets/images/projects/network-lab.png',
  ///   githubUrl: 'https://github.com/yourusername/network-lab',
  ///   demoUrl: '',
  /// ),
  /// ```
  static const List<Project> projects = <Project>[];
}
