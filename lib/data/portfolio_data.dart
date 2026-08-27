/// All resume content lives here. Edit this file to update the site —
/// no need to touch layout code.

class ExperienceEntry {
  final String role;
  final String company;
  final String period;
  final List<String> points;
  const ExperienceEntry({
    required this.role,
    required this.company,
    required this.period,
    required this.points,
  });
}

class ProjectEntry {
  final String name;
  final String description;
  const ProjectEntry({required this.name, required this.description});
}

class EducationEntry {
  final String title;
  final String institution;
  final String period;
  const EducationEntry({
    required this.title,
    required this.institution,
    required this.period,
  });
}

class PortfolioData {
  PortfolioData._();

  static const String name = 'Kanishka S';
  static const String role = 'Associate Flutter Developer';
  static const String tagline =
      'I build clean, responsive mobile UIs — turning designs into '
      'production Flutter screens that feel fast and feel right.';
  static const String location = 'Krishnapuram, Tamil Nadu';
  static const String phone = '+91 93457 51269';
  static const String email = 'kpskani123@gmail.com';
  static const String linkedin =
      'https://www.linkedin.com/in/kanishka-s-906582279';

  static const String about =
      'Associate Flutter Developer focused on building clean, responsive, '
      'and user-friendly mobile UIs. Skilled in Flutter, Dart, custom '
      'widgets, responsive layouts, UI implementation, animations, and API '
      'integration. Experienced in converting UI designs into functional '
      'mobile screens and creating consistent, visually appealing user '
      'experiences.';

  static const String skillsIntro =
      'I work end-to-end on Flutter apps — from converting Figma designs '
      'into pixel-accurate screens to wiring up REST APIs, Firebase, and '
      'state management, then shipping and maintaining the result in '
      'production.';

  static const List<ExperienceEntry> experience = [
    ExperienceEntry(
      role: 'Associate Flutter Developer',
      company: 'Mpeoples Business Solutions Pvt. Ltd.',
      period: 'Present',
      points: [
        'Lookit — developing and maintaining Flutter-based features, responsive UI, REST API integration, and content management functionality.',
        'Mpeoples HRMS — maintaining and enhancing the existing Flutter application, resolving issues, implementing updates, and supporting attendance, leave, permission, and employee management features.',
      ],
    ),
    ExperienceEntry(
      role: 'Associate Flutter Developer Intern',
      company: 'Mpeoples Business Solutions Pvt. Ltd.',
      period: 'Internship · Completed',
      points: [
        'Developed responsive mobile application UIs using Flutter and Dart.',
        'Converted UI/UX designs into functional Flutter screens.',
        'Created reusable widgets and maintained consistent UI across screens.',
        'Integrated REST APIs and handled API responses.',
        'Worked on content management, media uploads, attendance, and user interaction features.',
        'Debugged and resolved UI, API integration, and application issues.',
        'Used Git for version control and collaborated with the development team.',
      ],
    ),
  ];

  static const List<EducationEntry> education = [
    EducationEntry(
      title: 'B.E. — Computer Science and Engineering',
      institution: 'Sona College of Technology, Salem',
      period: '2021 – 2025',
    ),
    EducationEntry(
      title: 'Higher Secondary Education (HSC)',
      institution: 'Swami Vivekananda Matric Higher Secondary School, Arumbavur',
      period: '2020 – 2021',
    ),
    EducationEntry(
      title: 'Secondary Education (SSLC) — 90%',
      institution: 'Swami Vivekananda Matric Higher Secondary School, Arumbavur',
      period: '',
    ),
  ];

  static const List<String> coreSkills = [
    'Flutter',
    'Dart',
    'Java',
    'State Management — Provider',
    'UI/UX Design',
    'REST API',
    'Mobile App Development',
  ];

  static const List<String> tools = [
    'Firebase',
    'Figma',
    'Android Studio',
    'VS Code',
    'Git & GitHub',
  ];

  static const List<String> softSkills = [
    'Communication',
    'Problem Solving',
    'Team Collaboration',
  ];
}
