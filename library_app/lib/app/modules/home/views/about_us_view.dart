import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AboutUsView extends StatelessWidget {
  const AboutUsView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: const Text('About Our Library', 
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)
              ),
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                  ),
                ),
                child: Center(
                  child: Icon(Icons.library_books, size: 80, color: Colors.white.withOpacity(0.3)),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionTitle('Our Mission'),
                  const SizedBox(height: 12),
                  const Text(
                    'To empower our community by providing free and equal access to information, knowledge, and the joy of reading. We strive to be a hub for lifelong learning and cultural enrichment.',
                    style: TextStyle(fontSize: 16, color: Colors.black87, height: 1.5),
                  ),
                  const SizedBox(height: 32),
                  _buildSectionTitle('What We Offer'),
                  const SizedBox(height: 16),
                  _buildFeatureRow(Icons.auto_stories, 'Extensive Collection', 'Thousands of books across all genres.'),
                  _buildFeatureRow(Icons.laptop, 'Digital Learning', 'Access to e-books, journals, and online courses.'),
                  _buildFeatureRow(Icons.groups, 'Community Events', 'Workshops, book clubs, and children\'s storytime.'),
                  const SizedBox(height: 32),
                  _buildSectionTitle('Visit Us'),
                  const SizedBox(height: 12),
                  _buildInfoCard(
                    Icons.location_on, 'Location', '123 Library Street, Knowledge City',
                  ),
                  const SizedBox(height: 12),
                  _buildInfoCard(
                    Icons.access_time, 'Opening Hours', 'Mon - Sat: 9:00 AM - 8:00 PM',
                  ),
                  const SizedBox(height: 12),
                  _buildInfoCard(
                    Icons.phone, 'Contact', '+1 (555) 012-3456\ncontact@libraryapp.com',
                  ),
                  const SizedBox(height: 48),
                  const Center(
                    child: Text(
                      'v1.0.0',
                      style: TextStyle(color: Colors.grey),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Color(0xFF6A11CB),
      ),
    );
  }

  Widget _buildFeatureRow(IconData icon, String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFF6A11CB).withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: const Color(0xFF6A11CB), size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 2),
                Text(description, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoCard(IconData icon, String title, String content) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.blue, size: 28),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                Text(content, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
