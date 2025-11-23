import 'package:flutter/material.dart';
import '../widgets/navigation/transparent_app_bar.dart';
import '../widgets/navigation/bottom_navbar.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _emailNotifications = true;
  bool _pushNotifications = true;
  bool _darkModeEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFFBF5),
      body: Column(
        children: [
          TransparentAppBar(title: 'Settings', showBackButton: true),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Notifications Section
                  _buildSection(
                    title: 'Notifications',
                    icon: Icons.notifications,
                    children: [
                      _buildToggleTile(
                        title: 'Enable Notifications',
                        subtitle: 'Receive order updates',
                        value: _notificationsEnabled,
                        onChanged: (value) {
                          setState(() {
                            _notificationsEnabled = value;
                          });
                        },
                      ),
                      if (_notificationsEnabled) ...[
                        _buildToggleTile(
                          title: 'Email Notifications',
                          subtitle: 'Get updates via email',
                          value: _emailNotifications,
                          onChanged: (value) {
                            setState(() {
                              _emailNotifications = value;
                            });
                          },
                        ),
                        _buildToggleTile(
                          title: 'Push Notifications',
                          subtitle: 'Get push notifications',
                          value: _pushNotifications,
                          onChanged: (value) {
                            setState(() {
                              _pushNotifications = value;
                            });
                          },
                        ),
                      ],
                    ],
                  ),

                  // Appearance Section
                  _buildSection(
                    title: 'Appearance',
                    icon: Icons.palette,
                    children: [
                      _buildToggleTile(
                        title: 'Dark Mode',
                        subtitle: 'Switch to dark theme',
                        value: _darkModeEnabled,
                        onChanged: (value) {
                          setState(() {
                            _darkModeEnabled = value;
                          });
                        },
                      ),
                    ],
                  ),

                  // Account Section
                  _buildSection(
                    title: 'Account',
                    icon: Icons.person,
                    children: [
                      _buildNavigationTile(
                        title: 'Change Password',
                        subtitle: 'Update your password',
                        icon: Icons.lock,
                        onTap: () {
                          // Navigate to change password
                        },
                      ),
                      _buildNavigationTile(
                        title: 'Update Email',
                        subtitle: 'Change your email address',
                        icon: Icons.email,
                        onTap: () {
                          // Navigate to update email
                        },
                      ),
                      _buildNavigationTile(
                        title: 'Language',
                        subtitle: 'English',
                        icon: Icons.language,
                        onTap: () {
                          // Navigate to language selection
                        },
                      ),
                    ],
                  ),

                  // About Section
                  _buildSection(
                    title: 'About',
                    icon: Icons.info,
                    children: [
                      _buildInfoTile(
                        title: 'App Version',
                        value: '1.0.0',
                        icon: Icons.info_outline,
                      ),
                      _buildNavigationTile(
                        title: 'Terms & Conditions',
                        subtitle: 'Read our terms',
                        icon: Icons.description,
                        onTap: () {
                          // Navigate to terms
                        },
                      ),
                      _buildNavigationTile(
                        title: 'Privacy Policy',
                        subtitle: 'Read our privacy policy',
                        icon: Icons.privacy_tip,
                        onTap: () {
                          // Navigate to privacy policy
                        },
                      ),
                      _buildNavigationTile(
                        title: 'Help & Support',
                        subtitle: 'Get help with the app',
                        icon: Icons.help,
                        onTap: () {
                          // Navigate to support
                        },
                      ),
                    ],
                  ),

                  const SizedBox(height: 80),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: BottomNavbar(
        currentIndex: 2,
        onTap: (index) {
          if (index == 0) Navigator.of(context).pushNamed('/home');
          if (index == 1) Navigator.of(context).pushNamed('/order-status');
        },
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
          child: Row(
            children: [
              Icon(icon, size: 20, color: const Color(0xFF8B4513)),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey,
                  fontFamily: 'Poppins',
                ),
              ),
            ],
          ),
        ),
        Container(
          margin: const EdgeInsets.only(bottom: 24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10),
            ],
          ),
          child: Column(children: children),
        ),
      ],
    );
  }

  Widget _buildToggleTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          fontFamily: 'Poppins',
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          fontSize: 14,
          color: Colors.grey,
          fontFamily: 'Poppins',
        ),
      ),
      trailing: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        child: Switch(
          value: value,
          onChanged: onChanged,
          activeColor: const Color(0xFF8B4513),
        ),
      ),
    );
  }

  Widget _buildNavigationTile({
    required String title,
    required String subtitle,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return ListTile(
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F4F0),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 20, color: const Color(0xFF8B4513)),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          fontFamily: 'Poppins',
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          fontSize: 14,
          color: Colors.grey,
          fontFamily: 'Poppins',
        ),
      ),
      trailing: const Icon(Icons.chevron_right, color: Colors.grey),
    );
  }

  Widget _buildInfoTile({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFFF8F4F0),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 20, color: const Color(0xFF8B4513)),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          fontFamily: 'Poppins',
        ),
      ),
      trailing: Text(
        value,
        style: const TextStyle(
          fontSize: 14,
          color: Colors.grey,
          fontFamily: 'Poppins',
        ),
      ),
    );
  }
}
