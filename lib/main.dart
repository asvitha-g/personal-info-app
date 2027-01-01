import 'package:material_ui/material_ui.dart';

import 'pages/home_page.dart';
import 'pages/about_page.dart';
import 'pages/education_page.dart';
import 'pages/skills_page.dart';
import 'pages/projects_page.dart';
import 'pages/contact_page.dart';

void main() {
  runApp(const PersonalInfoApp());
}

class PersonalInfoApp extends StatelessWidget {
  const PersonalInfoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Personal Portfolio',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF54258A),
        ),
        fontFamily: 'Roboto',
      ),
      home: const PortfolioNavigation(),
    );
  }
}

class PortfolioNavigation extends StatefulWidget {
  const PortfolioNavigation({super.key});

  @override
  State<PortfolioNavigation> createState() =>
      _PortfolioNavigationState();
}

class _PortfolioNavigationState
    extends State<PortfolioNavigation> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    HomePage(),
    AboutPage(),
    EducationPage(),
    SkillsPage(),
    ProjectsPage(),
    ContactPage(),
  ];

  final List<NavigationDestination> destinations = const [
    NavigationDestination(
      icon: Icon(Icons.home_outlined),
      selectedIcon: Icon(Icons.home_rounded),
      label: 'Home',
    ),
    NavigationDestination(
      icon: Icon(Icons.person_outline),
      selectedIcon: Icon(Icons.person_rounded),
      label: 'About',
    ),
    NavigationDestination(
      icon: Icon(Icons.school_outlined),
      selectedIcon: Icon(Icons.school_rounded),
      label: 'Education',
    ),
    NavigationDestination(
      icon: Icon(Icons.code_outlined),
      selectedIcon: Icon(Icons.code_rounded),
      label: 'Skills',
    ),
    NavigationDestination(
      icon: Icon(Icons.folder_outlined),
      selectedIcon: Icon(Icons.folder_rounded),
      label: 'Projects',
    ),
    NavigationDestination(
      icon: Icon(Icons.mail_outline),
      selectedIcon: Icon(Icons.mail_rounded),
      label: 'Contact',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        backgroundColor: Colors.white,
        indicatorColor: const Color(0xFFE5D8FA),
        elevation: 8,
        destinations: destinations,
      ),
    );
  }
}
