import 'package:flutter/material.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Contact Information',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.blue[800],
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Icon(Icons.email, color: Colors.blue[700]),
                const SizedBox(width: 12),
                const Text('elijah24@valleyview.edu.gh'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.phone, color: Colors.blue[700]),
                const SizedBox(width: 12),
                const Text('+233 53 134 3868'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.location_on, color: Colors.blue[700]),
                const SizedBox(width: 12),
                const Text('Valley View University, Oyibi'),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.link, color: Colors.blue[700]),
                const SizedBox(width: 12),
                const Text('github.com/assurance05op'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}