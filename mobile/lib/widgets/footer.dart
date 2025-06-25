import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          _buildFooterLinks(),
          const SizedBox(height: 10),
          Text(
            '© ${DateTime.now().year} time. All rights reserved.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterLinks() {
    return Wrap(
      alignment: WrapAlignment.center,
      spacing: 32,
      runSpacing: 16,
      children: [
        _buildFooterSection(
          title: "About Us",
          links: [
            _buildFooterLink("About", "/about"),
            _buildFooterLink("Contact", "/contact"),
            _buildFooterLink("Privacy Policy", "/privacy"),
          ],
        ),
        _buildFooterSection(
          title: "Follow Us",
          links: [
            _buildSocialLink(
                Icons.facebook, "Facebook", "https://facebook.com/blog"),
            _buildSocialLink(
                Icons.camera_alt, "Instagram", "https://instagram.com/blog"),
          ],
        ),
      ],
    );
  }

  Widget _buildFooterSection(
      {required String title, required List<Widget> links}) {
    return SizedBox(
      width: 180,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: links),
        ],
      ),
    );
  }

  Widget _buildFooterLink(String text, String route) {
    return GestureDetector(
      onTap: () => Get.toNamed(route),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 2),
        child: Text(text, style: TextStyle(fontSize: 14, color: Colors.blue)),
      ),
    );
  }

  Widget _buildSocialLink(IconData icon, String text, String url) {
    return GestureDetector(
      onTap: () => Get.toNamed(url),
      child: Row(
        children: [
          Icon(icon, size: 18, color: Colors.blue),
          const SizedBox(width: 6),
          Text(text, style: const TextStyle(fontSize: 14, color: Colors.blue)),
        ],
      ),
    );
  }
}
