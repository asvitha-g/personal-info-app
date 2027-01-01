import 'package:material_ui/material_ui.dart';

class SkillsPage extends StatelessWidget {
  const SkillsPage({super.key});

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
                'WHAT I CAN DO',
                style: TextStyle(
                  color: purple,
                  fontSize: 13,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'My Skills',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF302044),
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Technologies and tools I am learning and exploring.',
                style: TextStyle(
                  color: Color(0xFF655B70),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 25),

              _skillSection(
                'Programming Languages',
                Icons.code_rounded,
                [
                  _Skill('C', 0.75),
                  _Skill('Python', 0.80),
                  _Skill('Java', 0.65),
                  _Skill('C#', 0.65),
                ],
              ),

              const SizedBox(height: 18),

              _skillSection(
                'Web Development',
                Icons.web_rounded,
                [
                  _Skill('HTML', 0.90),
                  _Skill('CSS', 0.85),
                  _Skill('JavaScript', 0.70),
                  _Skill('PHP', 0.65),
                ],
              ),

              const SizedBox(height: 18),

              _skillSection(
                'Database',
                Icons.storage_rounded,
                [
                  _Skill('SQL', 0.75),
                  _Skill('MySQL', 0.75),
                ],
              ),

              const SizedBox(height: 18),

              _skillSection(
                'Mobile Development',
                Icons.phone_android_rounded,
                [
                  _Skill('Flutter', 0.65),
                  _Skill('Dart', 0.65),
                ],
              ),

              const SizedBox(height: 18),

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
                      Icons.trending_up_rounded,
                      color: Colors.white,
                      size: 35,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Always Improving!',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 7),
                    Text(
                      'I believe consistent practice and '
                          'continuous learning help me grow.',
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

  Widget _skillSection(
      String title,
      IconData icon,
      List<_Skill> skills,
      ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFE4D5F7),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: purple, size: 24),
              const SizedBox(width: 10),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF302044),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          ...skills.map((skill) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        skill.name,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF443650),
                        ),
                      ),
                      Text(
                        '${(skill.level * 100).round()}%',
                        style: const TextStyle(
                          color: purple,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: LinearProgressIndicator(
                      value: skill.level,
                      minHeight: 8,
                      backgroundColor: const Color(0xFFEDE5F7),
                      valueColor:
                      const AlwaysStoppedAnimation<Color>(
                        Color(0xFF8959C7),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}

class _Skill {
  final String name;
  final double level;

  const _Skill(this.name, this.level);
}
