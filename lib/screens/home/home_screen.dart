import 'package:agri_lab_app/data/dummy_data.dart';
import 'package:agri_lab_app/screens/learning/module_detail_screen.dart';
import 'package:flutter/material.dart';
import '../../core/app_colors.dart';
import '../learning/learning_module_screen.dart';
import '../activity/pre_hands_on_activity_screen.dart';
import '../quiz/quiz_screen.dart';
import '../progress/progress_screen.dart';
import '../tutorial/tutorial_screen.dart';


class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int currentIndex = 0;

  final List<Widget> screens = const [
    _HomeContent(),
    LearningModuleScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[currentIndex],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: 'Modules',
          ),
        ],
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  void goTo(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('AgriLab', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('Learn to Code', style: TextStyle(fontSize: 12)),
          ],
        ),
        actions: const [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: Icon(Icons.bar_chart),
          ),
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.person_outline),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeCard(),
            const SizedBox(height: 16),
            _buildStatsRow(),
            const SizedBox(height: 20),

            const Text(
              'Learning Path',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),
            const SizedBox(height: 12),

            _buildModuleCard(
              title: 'Sequencing',
              subtitle: 'Plant seeds in the right order',
              onTap: () => goTo(context, ModuleDetailScreen(module: learningModules[0])),
            ),

            const SizedBox(height: 12),

            _buildModuleCard(
              title: 'Input/Output',
              subtitle: 'Monitor soil sensors and water plants',
              onTap: () => goTo(context, ModuleDetailScreen(module: learningModules[1])),
            ),

            const SizedBox(height: 20),

            const Text(
              'Quick Access',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: AppColors.textDark,
              ),
            ),

            const SizedBox(height: 12),

            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              children: [
                _quickCard(
                  context,
                  'Activity',
                  Icons.extension,
                  () => goTo(context, PreHandsOnActivityScreen(moduleTitle: 'Activity')),
                ),
                _quickCard(
                  context,
                  'Progress',
                  Icons.show_chart,
                  () => goTo(context, const ProgressScreen()),
                ),
                _quickCard(
                  context,
                  'Tutorial',
                  Icons.school,
                  () => goTo(context, const TutorialScreen()),
                ),
                _quickCard(
                  context,
                  'Quiz',
                  Icons.quiz,
                  () => goTo(context, const QuizScreen()),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '☀ Good morning!',
            style: TextStyle(color: Colors.white),
          ),
          const SizedBox(height: 10),
          const Text(
            'Welcome to AgriLab',
            style: TextStyle(
              color: Colors.white,
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Master programming through agriculture',
            style: TextStyle(color: Colors.white),
          ),
          const SizedBox(height: 16),

          Row(
            children: const [
              Expanded(child: _MiniBox(title: '0', subtitle: 'Day Streak')),
              SizedBox(width: 10),
              Expanded(child: _MiniBox(title: '0', subtitle: 'Plants')),
              SizedBox(width: 10),
              Expanded(child: _MiniBox(title: '0%', subtitle: 'Complete')),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildStatsRow() {
    return Row(
      children: const [
        Expanded(child: _StatCard('Water', '0L', Icons.water_drop)),
        SizedBox(width: 10),
        Expanded(child: _StatCard('Badges', '0', Icons.emoji_events)),
        SizedBox(width: 10),
        Expanded(child: _StatCard('XP', '0', Icons.eco)),
      ],
    );
  }

  Widget _buildModuleCard({
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Card(
      child: ListTile(
        leading: const Icon(Icons.list_alt, color: AppColors.primary),
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: ElevatedButton(
          onPressed: onTap,
          child: const Text('Start'),
        ),
      ),
    );
  }

  Widget _quickCard(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Card(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 30, color: AppColors.primary),
              const SizedBox(height: 8),
              Text(title),
            ],
          ),
        ),
      ),
    );
  }
}

class _MiniBox extends StatelessWidget {
  final String title;
  final String subtitle;

  const _MiniBox({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white24,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            subtitle,
            style: const TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _StatCard(this.title, this.value, this.icon);

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Column(
          children: [
            Icon(icon, color: AppColors.primary),
            const SizedBox(height: 10),
            Text(title),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}