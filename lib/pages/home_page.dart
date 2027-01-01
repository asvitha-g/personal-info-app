
import 'package:material_ui/material_ui.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  static const Color darkPurple = Color(0xFF54258A);
  static const Color lightPurple = Color(0xFFF3EDFF);

  @override
  Widget build(BuildContext context) {
    return Container(
      color: lightPurple,
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'MY PORTFOLIO',
                        style: TextStyle(
                          color: darkPurple,
                          fontSize: 13,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 2,
                        ),
                      ),
                      SizedBox(height: 5),
                      Text(
                        'Welcome! 👋',
                        style: TextStyle(
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF302044),
                        ),
                      ),
                    ],
                  ),
                  CircleAvatar(
                    radius: 25,
                    backgroundColor: Colors.white,
                    child: Icon(
                      Icons.person_outline,
                      color: darkPurple,
                      size: 30,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 28),

              // Profile Card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF54258A),
                      Color(0xFF9B72CF),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: darkPurple..withValues(alpha: 0.5),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: const CircleAvatar(
                        radius: 55,
                        backgroundImage:
                        AssetImage('assets/Asvitha.jpeg'),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Asvitha N',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 7),
                    const Text(
                      'MCA Student | Aspiring Developer',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 18,
                        vertical: 9,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Explore My Portfolio ✨',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 28),

              // Introduction
              const Text(
                'About My Journey',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF302044),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'I am passionate about technology and software '
                    'development. I enjoy learning new skills and '
                    'creating useful applications.',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.7,
                  color: Color(0xFF655B70),
                ),
              ),

              const SizedBox(height: 25),

              // Highlights
              const Text(
                'Portfolio Highlights',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF302044),
                ),
              ),
              const SizedBox(height: 14),

              Row(
                children: [
                  Expanded(
                    child: _highlightCard(
                      Icons.school_rounded,
                      'Education',
                      'MCA Student',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _highlightCard(
                      Icons.code_rounded,
                      'Skills',
                      'Developer',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                children: [
                  Expanded(
                    child: _highlightCard(
                      Icons.folder_copy_rounded,
                      'Projects',
                      'My Work',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _highlightCard(
                      Icons.workspace_premium_rounded,
                      'Experience',
                      'Internships',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Footer
              Center(
                child: Text(
                  'Learning • Creating • Growing 💜',
                  style: TextStyle(
                    color: darkPurple,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
              ),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }

  Widget _highlightCard(
      IconData icon,
      String title,
      String subtitle,
      ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 20,
        horizontal: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE4D5F7)),
      ),
      child: Column(
        children: [
          Icon(icon, color: darkPurple, size: 30),
          const SizedBox(height: 10),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 14,
              color: Color(0xFF302044),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}
