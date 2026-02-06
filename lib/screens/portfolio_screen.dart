import 'package:flutter/material.dart';
import '../widgets/header_section.dart';
import '../widgets/bio_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/education_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/contact_section.dart';
import '../models/portfolio_data.dart';

class PortfolioScreen extends StatelessWidget {
  final PortfolioData data;

  const PortfolioScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(data.name), // Use your name in app bar
        elevation: 4,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Check if screen is tablet size (≥600px)
          final isTablet = constraints.maxWidth >= 600;
          
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: isTablet ? _buildTabletLayout() : _buildMobileLayout(),
            ),
          );
        },
      ),
    );
  }

  Widget _buildMobileLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HeaderSection(name: data.name, title: data.title),
        const SizedBox(height: 24),
        BioSection(bio: data.bio),
        const SizedBox(height: 16),
        SkillsSection(skills: data.skills),
        const SizedBox(height: 16),
        EducationSection(education: data.education),
        const SizedBox(height: 16),
        ProjectsSection(projects: data.projects),
        const SizedBox(height: 16),
        const ContactSection(),
      ],
    );
  }

  Widget _buildTabletLayout() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        HeaderSection(name: data.name, title: data.title),
        const SizedBox(height: 24),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  BioSection(bio: data.bio),
                  const SizedBox(height: 16),
                  EducationSection(education: data.education),
                  const SizedBox(height: 16),
                  const ContactSection(),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              flex: 2,
              child: Column(
                children: [
                  SkillsSection(skills: data.skills),
                  const SizedBox(height: 16),
                  ProjectsSection(projects: data.projects),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }
}