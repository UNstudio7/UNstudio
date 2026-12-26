
import 'package:flutter/material.dart';

void main() {
  runApp(const UNstudioApp());
}

class UNstudioApp extends StatelessWidget {
  const UNstudioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UNstudio',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF10101A),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF9B6DFF),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, dynamic>> tools = const [
    {'name': 'Photo Editor', 'icon': Icons.photo_camera, 'color': Color(0xFF8B5CF6)},
    {'name': 'Video Editor', 'icon': Icons.video_library, 'color': Color(0xFFEC4899)},
    {'name': 'AI Image Studio', 'icon': Icons.auto_awesome, 'color': Color(0xFF06B6D4)},
    {'name': 'Graphic Design', 'icon': Icons.palette, 'color': Color(0xFFF59E0B)},
    {'name': 'My Projects', 'icon': Icons.folder, 'color': Color(0xFF10B981)},
    {'name': 'Templates', 'icon': Icons.dashboard, 'color': Color(0xFFEF4444)},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF10101A),
        title: const Text(
          'UNstudio',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        actions: const [
          Icon(Icons.notifications_none),
          SizedBox(width: 18),
          Icon(Icons.account_circle_outlined),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF7138D9), Color(0xFF30206B)],
                ),
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('WELCOME TO', style: TextStyle(letterSpacing: 2)),
                  SizedBox(height: 8),
                  Text(
                    'UNstudio',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text('Your All-in-One Creative Studio'),
                  SizedBox(height: 18),
                  Text('Create. Edit. Imagine.'),
                ],
              ),
            ),
            const SizedBox(height: 28),
            const Text(
              'Creative Tools',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: tools.length,
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.15,
              ),
              itemBuilder: (context, index) {
                final tool = tools[index];
                return InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${tool['name']} - Coming Soon!'),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1D1D2B),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: (tool['color'] as Color).withOpacity(0.4),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          tool['icon'] as IconData,
                          size: 34,
                          color: tool['color'] as Color,
                        ),
                        const SizedBox(height: 14),
                        Text(
                          tool['name'] as String,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 28),
            const Text(
              'Your Creative Journey Starts Here',
              style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Explore your creativity with UNstudio.',
              style: TextStyle(color: Colors.white60),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF1D1D2B),
        selectedIndex: 0,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            label: 'Explore',
          ),
          NavigationDestination(
            icon: Icon(Icons.folder_outlined),
            label: 'Projects',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}
