import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'widgets/nav_bar.dart';
import 'widgets/hero_section.dart';
import 'widgets/about_section.dart';
import 'widgets/experience_section.dart';
import 'widgets/education_section.dart';
import 'widgets/skills_section.dart';
import 'widgets/contact_footer.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kanishka S — Flutter Developer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: AppColors.ink,
        splashFactory: NoSplash.splashFactory,
        highlightColor: Colors.transparent,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  final List<GlobalKey> _sectionKeys = List.generate(5, (_) => GlobalKey());

  static const List<String> _navItems = [
    'About',
    'Experience',
    'Education',
    'Skills',
    'Contact',
  ];

  void _scrollTo(int index) {
    final ctx = _sectionKeys[index].currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: NavBar(items: _navItems, onSelect: _scrollTo),
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            HeroSection(onViewWork: () => _scrollTo(1)),
            KeyedSubtree(key: _sectionKeys[0], child: const AboutSection()),
            KeyedSubtree(key: _sectionKeys[1], child: const ExperienceSection()),
            KeyedSubtree(key: _sectionKeys[2], child: const EducationSection()),
            KeyedSubtree(key: _sectionKeys[3], child: const SkillsSection()),
            KeyedSubtree(key: _sectionKeys[4], child: const ContactFooter()),
          ],
        ),
      ),
    );
  }
}
