import 'package:material_ui/material_ui.dart';

class EducationPage extends StatelessWidget {
  const EducationPage({super.key});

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
                'MY JOURNEY',
                style: TextStyle(
                  color: purple,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Education',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF302044),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'My academic journey and qualifications.',
                style: TextStyle(
                  color: Color(0xFF655B70),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 30),

              _educationCard(
                icon: Icons.school_rounded,
                level: 'POSTGRADUATE',
                degree: 'Master of Computer Applications',
                college: 'PSG College of Arts & Science',
                year: '2026 – 2028',
                status: 'Currently Pursuing',
                current: true,
              ),

              _timelineLine(),

              _educationCard(
                icon: Icons.menu_book_rounded,
                level: 'UNDERGRADUATE',
                degree: 'B.Sc. Information Technology',
                college: 'Sri Kaliswari College',
                year: '2023 – 2026',
                status: 'Completed',
              ),

              _timelineLine(),

              _educationCard(
                icon: Icons.auto_stories_rounded,
                level: 'HIGHER SECONDARY',
                degree: 'Higher Secondary Education',
                college: 'School Education',
                year: '2022 – 2023',
                status: 'Completed',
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
                      Icons.lightbulb_outline,
                      color: Colors.white,
                      size: 35,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Learning Never Stops!',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 7),
                    Text(
                      'Every step in education brings me '
                          'closer to my goals.',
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

  Widget _timelineLine() {
    return Padding(
      padding: const EdgeInsets.only(left: 30),
      child: Container(
        width: 2,
        height: 25,
        color: const Color(0xFFB99ADC),
      ),
    );
  }

  Widget _educationCard({
    required IconData icon,
    required String level,
    required String degree,
    required String college,
    required String year,
    required String status,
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
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0E7FC),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Icon(icon, color: purple, size: 25),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  level,
                  style: const TextStyle(
                    color: purple,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            degree,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: Color(0xFF302044),
            ),
          ),
          const SizedBox(height: 7),
          Text(
            college,
            style: const TextStyle(
              color: Color(0xFF655B70),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                year,
                style: const TextStyle(
                  color: purple,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Flexible(
                child: Text(
                  status,
                  textAlign: TextAlign.end,
                  style: TextStyle(
                    color: current
                        ? Colors.deepPurple
                        : Colors.green,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
