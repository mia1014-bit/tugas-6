import 'package:flutter/material.dart';
import 'screens/todo_list_screen.dart';
import 'screens/shopping_list_screen.dart';

void main() {
  runApp(const TugasApp());
}

class TugasApp extends StatelessWidget {
  const TugasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Daily Helper',
      theme: ThemeData(
        primaryColor: const Color(0xFFFFB6C1),
        fontFamily: 'Poppins',
        scaffoldBackgroundColor: const Color(0xFFFFF0F5),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFFFB6C1),
          brightness: Brightness.light,
        ).copyWith(
          secondary: const Color(0xFFFFB6C1),
          surface: Colors.white,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFFF0F5), // Lavender blush
              Color(0xFFFFE4E1), // Misty rose
              Color(0xFFFFB6C1), // Light pink
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        width: double.infinity,
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Logo/Icon Container
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFFB6C1).withOpacity(0.3),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.note_alt_rounded,
                  size: 64,
                  color: Color(0xFFFF69B4),
                ),
              ),
              const SizedBox(height: 32),

              // Title
              const Text(
                'Daily Notes',
                style: TextStyle(
                  fontSize: 36,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFFFF69B4),
                  letterSpacing: 1.2,
                  shadows: [
                    Shadow(
                      color: Color(0xFFFFB6C1),
                      offset: Offset(0, 2),
                      blurRadius: 4,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Subtitle
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: const Text(
                  'Atur Kegiatan & Belanjamu\ndengan Mudah! ✨',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Color(0xFF8B5A7F),
                    fontWeight: FontWeight.w500,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 60),

              // Todo List Button
              _buildMenuButton(
                context,
                icon: Icons.task_alt_rounded,
                label: 'Todo List',
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFB6C1), Color(0xFFFF69B4)],
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const TodoListScreen()),
                  );
                },
              ),
              const SizedBox(height: 20),

              // Shopping List Button
              _buildMenuButton(
                context,
                icon: Icons.shopping_bag_rounded,
                label: 'Shopping List',
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF69B4), Color(0xFFFF1493)],
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const ShoppingListScreen()),
                  );
                },
              ),
              const SizedBox(height: 60),

              // Footer
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.7),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text(
                  '© 2025 Mia Faradila',
                  style: TextStyle(
                    fontSize: 13,
                    color: Color(0xFF8B5A7F),
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuButton(
      BuildContext context, {
        required IconData icon,
        required String label,
        required Gradient gradient,
        required VoidCallback onPressed,
      }) {
    return Container(
      width: 280,
      height: 65,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(35),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF69B4).withOpacity(0.4),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(35),
          ),
          elevation: 0,
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
        ),
        child: Ink(
          decoration: BoxDecoration(
            gradient: gradient,
            borderRadius: BorderRadius.circular(35),
          ),
          child: Container(
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  icon,
                  color: Colors.white,
                  size: 28,
                ),
                const SizedBox(width: 12),
                Text(
                  label,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}