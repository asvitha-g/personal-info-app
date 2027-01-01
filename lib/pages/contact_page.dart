
import 'package:material_ui/material_ui.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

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
                'GET IN TOUCH',
                style: TextStyle(
                  color: purple,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Contact Me',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF302044),
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Have an opportunity or want to connect? '
                    'Feel free to reach out!',
                style: TextStyle(
                  color: Color(0xFF655B70),
                  fontSize: 14,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 25),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF54258A),
                      Color(0xFF9B72CF),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.mark_email_read_rounded,
                      color: Colors.white,
                      size: 42,
                    ),
                    SizedBox(height: 12),
                    Text(
                      "Let's Connect!",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'I would love to hear from you.',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                'My Contact Details',
                style: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF302044),
                ),
              ),
              const SizedBox(height: 15),

              _contactCard(
                Icons.email_rounded,
                'EMAIL',
                'your.email@example.com',
              ),

              const SizedBox(height: 12),

              _contactCard(
                Icons.link_rounded,
                'LINKEDIN',
                'linkedin.com/in/asvitha-g',
              ),

              const SizedBox(height: 12),

              _contactCard(
                Icons.code_rounded,
                'GITHUB',
                'github.com/asvitha-g',
              ),

              const SizedBox(height: 12),

              _contactCard(
                Icons.terminal_rounded,
                'LEETCODE',
                'leetcode.com/u/Asvitha19/',
              ),

              const SizedBox(height: 25),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: const Color(0xFFE4D5F7),
                  ),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.favorite_rounded,
                      color: purple,
                      size: 28,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Thank You for Visiting!',
                      style: TextStyle(
                        color: Color(0xFF302044),
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                    SizedBox(height: 7),
                    Text(
                      'Your time and interest mean a lot to me.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF655B70),
                        fontSize: 13,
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

  Widget _contactCard(
      IconData icon,
      String label,
      String value,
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
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF0E7FC),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: purple, size: 23),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    color: purple,
                    fontWeight: FontWeight.bold,
                    fontSize: 11,
                    letterSpacing: 1,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: const TextStyle(
                    color: Color(0xFF302044),
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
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
