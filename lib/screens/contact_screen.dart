import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/app_theme.dart';
// Animation utilities are not currently used in this file

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Aloqa'),
        backgroundColor: Colors.transparent,
        foregroundColor: AppTheme.primaryBlack,
        elevation: 0,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [AppTheme.primaryYellow, Colors.white],
            stops: [0.0, 0.3],
          ),
        ),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildInfoCard(
                title: 'Aloqa ma\'lumotlari',
                children: [
                  _buildInfoRow(
                    Icons.email,
                    'Email:',
                    'streettaxi111@gmail.com',
                  ),
                  _buildInfoRow(
                    Icons.language,
                    'Vebsayt:',
                    'www.streettaxi.uz',
                  ),
                  _buildInfoRow(Icons.phone, 'Telefon:', '+998 90 120 78 60'),
                  _buildInfoRow(
                    Icons.location_on,
                    'Manzil:',
                    'Toshkent shahar, Yunusobod tumani, 9-2A-107-uy, 100039',
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _buildInfoCard(
                title: 'DUNUS ma\'lumotlari',
                children: [
                  _buildInfoRow(
                    Icons.phone,
                    'DUNUS uchun telefon:',
                    '+998 90 120 78 60',
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'DUNUS raqami so\'ralganda ushbu raqam orqali bog\'lanishingiz mumkin.',
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _buildContactButton(
                'Email orqali bog\'lanish',
                Icons.email,
                'mailto:streettaxi111@gmail.com',
              ),
              const SizedBox(height: 12),
              _buildContactButton(
                'Vebsaytga o\'tish',
                Icons.language,
                'https://www.streettaxi.uz',
              ),
              const SizedBox(height: 12),
              _buildContactButton(
                'Qo\'ng\'iroq qilish',
                Icons.phone,
                'tel:+998901207860',
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoCard({
    required String title,
    required List<Widget> children,
  }) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryBlack,
                ),
              ),
              const Divider(),
              ...children,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppTheme.primaryYellow),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(value, style: const TextStyle(fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContactButton(String text, IconData icon, String url) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      margin: const EdgeInsets.symmetric(vertical: 8),
      child: ElevatedButton.icon(
        onPressed: () => _launchUrl(url),
        icon: Icon(icon),
        label: Text(text),
        style: ElevatedButton.styleFrom(
          minimumSize: Size(double.maxFinite, 60),
          backgroundColor: AppTheme.primaryYellow,
          foregroundColor: AppTheme.primaryBlack,
          padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 0,
        ),
      ),
    );
  }
}
