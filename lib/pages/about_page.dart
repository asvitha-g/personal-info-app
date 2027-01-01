import 'package:material_ui/material_ui.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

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
                'ABOUT ME',
                style: TextStyle(
                  color: purple,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Get to Know Me',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF302044),
                ),
              ),
              const SizedBox(height: 25),

              Center(
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                    color: Color(0xFFDCC8F5),
                    shape: BoxShape.circle,
                  ),
                  child: const CircleAvatar(
                    radius: 65,
                    backgroundImage:
                    AssetImage('assets/Asvitha.jpeg'),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              const Center(
                child: Text(
                  'Asvitha N',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF302044),
                  ),
                ),
              ),
              const Center(
                child: Text(
                  'Aspiring Software Developer',
                  style: TextStyle(
                    color: purple,
                    fontSize: 14,
                  ),
                ),
              ),

              const SizedBox(height: 28),

              _sectionCard(
                icon: Icons.person_outline,
                title: 'Who Am I?',
                description:
                'I am Asvitha, currently pursuing my Master '
                    'of Computer Applications (MCA). I completed '
                    'my Bachelor of Science in Information '
                    'Technology. I am passionate about learning '
                    'technology and building creative software '
                    'solutions.',
              ),

              const SizedBox(height: 15),

              _sectionCard(
                icon: Icons.flag_outlined,
                title: 'My Career Goal',
                description:
                'My goal is to become a skilled Full Stack '
                    'Developer. I want to improve my technical '
                    'knowledge, develop real-world applications '
                    'and grow as a software professional.',
              ),

              const SizedBox(height: 15),

              _sectionCard(
                icon: Icons.favorite_border,
                title: 'My Interests',
                description:
                '• Web Development\n'
                    '• Mobile App Development\n'
                    '• Programming and Problem Solving\n'
                    '• Exploring New Technologies\n'
                    '• UI Design and Creativity',
              ),

              const SizedBox(height: 25),

              const Center(
                child: Text(
                  'Dream Big. Learn Every Day. 💜',
                  style: TextStyle(
                    color: purple,
                    fontWeight: FontWeight.bold,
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

  Widget _sectionCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFE4D5F7),
        ),
        boxShadow: [
          BoxShadow(
            color: purple.withValues(alpha: 0.5),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: purple, size: 25),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF302044),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: const TextStyle(
              fontSize: 14,
              height: 1.7,
              color: Color(0xFF655B70),
            ),
          ),
        ],
      ),
    );
  }
}
