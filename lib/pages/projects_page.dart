import 'package:material_ui/material_ui.dart';

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  static const Color purple = Color(0xFF54258A);
  static const Color background = Color(0xFFF3EDFF);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: background,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'MY WORK',
                style: TextStyle(
                  color: purple,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Projects & Achievements',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF302044),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'A collection of my learning journey and creations.',
                style: TextStyle(
                  color: Color(0xFF655B70),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 25),

              _projectCard(
                icon: Icons.local_hospital_rounded,
                category: 'WEB DEVELOPMENT',
                title: 'Healthcare Management System',
                description:
                'A web-based project designed to manage '
                    'healthcare information using HTML, CSS, '
                    'JavaScript, PHP and MySQL.',
                technologies: 'HTML • CSS • JavaScript • PHP • MySQL',
              ),

              const SizedBox(height: 18),

              _projectCard(
                icon: Icons.account_circle_rounded,
                category: 'FLUTTER DEVELOPMENT',
                title: 'Profile Card App',
                description:
                'A professional profile card application '
                    'built using basic Flutter widgets as part '
                    'of my internship assessment.',
                technologies: 'Flutter • Dart',
              ),

              const SizedBox(height: 18),

              _projectCard(
                icon: Icons.dashboard_rounded,
                category: 'FLUTTER DEVELOPMENT',
                title: 'Personal Portfolio App',
                description:
                'A multi-page mobile portfolio application '
                    'showcasing my profile, education, skills, '
                    'projects and contact information.',
                technologies: 'Flutter • Dart',
                current: true,
              ),

              const SizedBox(height: 28),

              const Text(
                'Internship Experience',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF302044),
                ),
              ),
              const SizedBox(height: 15),

              _experienceCard(
                'Beskilled',
                'Flutter Development Intern',
                'Learning Flutter and developing mobile '
                    'applications through practical assessments.',
              ),

              const SizedBox(height: 13),

              _experienceCard(
                'Anjana Infotech',
                'Web Development Intern',
                'Practical exposure to web development.',
              ),

              const SizedBox(height: 25),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF54258A),
                      Color(0xFF9B72CF),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.emoji_events_rounded,
                      color: Colors.white,
                      size: 35,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Every Project is a New Achievement!',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 7),
                    Text(
                      'Building, learning and improving '
                          'one step at a time.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white70,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _projectCard({
    required IconData icon,
    required String category,
    required String title,
    required String description,
    required String technologies,
    bool current = false,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: current
              ? const Color(0xFF9B72CF)
              : const Color(0xFFE4D5F7),
          width: current ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: purple..withValues(alpha: 0.5),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: const Color(0xFFF0E7FC),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: purple, size: 28),
          ),
          const SizedBox(height: 14),
          Text(
            category,
            style: const TextStyle(
              color: purple,
              fontSize: 11,
              fontWeight: FontWeight.bold,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF302044),
            ),
          ),
          const SizedBox(height: 9),
          Text(
            description,
            style: const TextStyle(
              color: Color(0xFF655B70),
              fontSize: 13,
              height: 1.6,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFF6F1FC),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              technologies,
              style: const TextStyle(
                color: purple,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _experienceCard(
      String company,
      String role,
      String description,
      ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE4D5F7),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.workspace_premium_rounded,
            color: purple,
            size: 28,
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  company,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF302044),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  role,
                  style: const TextStyle(
                    color: purple,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  description,
                  style: const TextStyle(
                    color: Color(0xFF655B70),
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
