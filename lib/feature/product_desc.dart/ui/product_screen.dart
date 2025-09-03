import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // User Info Section
            Card(
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Matilda Brown',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.email_outlined, size: 16),
                        const SizedBox(width: 8),
                        Text(
                          'matilda@com@gmail.com',
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Profile Options
            _buildProfileOption(
              title: 'My orders',
              subtitle: 'Ahead your to clean',
              icon: Icons.shopping_bag_outlined,
            ),

            _buildDivider(),

            _buildProfileOption(
              title: 'Shipping addresses',
              subtitle: '2 approves',
              icon: Icons.location_on_outlined,
            ),

            _buildDivider(),

            _buildProfileOption(
              title: 'Payment methods',
              subtitle: 'You > 5%',
              icon: Icons.credit_card_outlined,
            ),

            _buildDivider(),

            _buildProfileOption(
              title: 'Promocodes',
              subtitle: 'You have several promocodes',
              icon: Icons.local_offer_outlined,
            ),

            _buildDivider(),

            _buildProfileOption(
              title: 'My reviews',
              subtitle: 'For more on 4 items',
              icon: Icons.star_border_outlined,
            ),

            _buildDivider(),

            _buildProfileOption(
              title: 'Settings',
              subtitle: 'Not content, password',
              icon: Icons.settings_outlined,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileOption({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () {
        // Handle tap on each option
      },
    );
  }

  Widget _buildDivider() {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, right: 16.0),
      child: Divider(height: 1, color: Colors.grey[300]),
    );
  }
}
