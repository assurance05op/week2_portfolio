import 'package:flutter/material.dart';
import 'screens/portfolio_screen.dart';
import 'models/portfolio_data.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Create your portfolio data - REPLACE WITH YOUR INFO!
    final portfolioData = PortfolioData(
      name: 'Elijah Nii Nortey Dowuona', // ← Your name here
      title: '300 Level BSc. Information Technology Student',
      bio: 'Passionate Information Technology student at Valley View University with a strong interest in mobile app development and software engineering. Currently focusing on Flutter and Dart to build cross-platform applications. Eager to apply theoretical knowledge to practical projects and contribute to innovative solutions.',
      skills: [
        'Flutter', 'Dart', 'Firebase', 'Git/GitHub',
        'REST APIs', 'Java', 'Python', 'SQL',
        'Problem Solving', 'UI/UX Design'
      ],
      education: [
        Education(
          institution: 'Valley View University',
          degree: 'BSc. Information Technology',
          year: '2026-Present (300 Level)',
        ),
        Education(
          institution: 'Your Previous School',
          degree: 'WASSCE Certificate',
          year: '2020-2023',
        ),
      ],
      projects: [
        Project(
          title: 'E-Commerce Mobile App',
          description: 'Developed a full-featured e-commerce application with product listings, cart functionality, and user authentication.',
          technologies: ['Flutter', 'Dart', 'Firebase', 'Provider'],
        ),
        Project(
          title: 'Weather Forecast App',
          description: 'Created a weather application that displays current conditions and 5-day forecasts using a public weather API.',
          technologies: ['Flutter', 'Dart', 'REST API', 'JSON'],
        ),
        Project(
          title: 'Student Management System',
          description: 'Built a desktop application for managing student records, grades, and course registrations.',
          technologies: ['Java', 'JavaFX', 'MySQL'],
        ),
      ],
    );

    return MaterialApp(
      title: '${portfolioData.name} - Portfolio',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: PortfolioScreen(data: portfolioData),
    );
  }
}