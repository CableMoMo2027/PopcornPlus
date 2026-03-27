// import 'package:flutter/material.dart';
// import 'package:flutter_secure_storage/flutter_secure_storage.dart';
// import 'package:ggez2/Screen/login_screen.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class SettingsPage extends StatefulWidget {
//   const SettingsPage({super.key});

//   @override
//   State<SettingsPage> createState() => _SettingsPageState();
// }

// class _SettingsPageState extends State<SettingsPage> {
//   bool _notificationsEnabled = true;
//   bool _darkModeEnabled = true;
//   bool _autoPlayTrailers = false;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: const Color(0xFF121212),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF1C1C1C),
//         elevation: 0,
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.white),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: const Text(
//           'Settings',
//           style: TextStyle(
//             color: Colors.white,
//             fontSize: 20,
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ),
//       body: SingleChildScrollView(
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             // Account Section
//             _buildSectionHeader('Account'),
//             _buildSettingItem(
//               icon: Icons.person_outline,
//               title: 'Edit Profile',
//               subtitle: 'Change your profile information',
//               onTap: () {
//                 _showComingSoon(context, 'Edit Profile');
//               },
//             ),
//             _buildSettingItem(
//               icon: Icons.lock_outline,
//               title: 'Change Password',
//               subtitle: 'Update your password',
//               onTap: () {
//                 _showComingSoon(context, 'Change Password');
//               },
//             ),
//             _buildSettingItem(
//               icon: Icons.email_outlined,
//               title: 'Email Settings',
//               subtitle: 'Manage email preferences',
//               onTap: () {
//                 _showComingSoon(context, 'Email Settings');
//               },
//             ),

//             const Divider(color: Color(0xFF2C2C2C), height: 1),

//             // Preferences Section
//             _buildSectionHeader('Preferences'),
//             _buildSwitchItem(
//               icon: Icons.notifications_outlined,
//               title: 'Notifications',
//               subtitle: 'Enable push notifications',
//               value: _notificationsEnabled,
//               onChanged: (value) {
//                 setState(() {
//                   _notificationsEnabled = value;
//                 });
//               },
//             ),
//             _buildSwitchItem(
//               icon: Icons.dark_mode_outlined,
//               title: 'Dark Mode',
//               subtitle: 'Use dark theme',
//               value: _darkModeEnabled,
//               onChanged: (value) {
//                 setState(() {
//                   _darkModeEnabled = value;
//                 });
//               },
//             ),
//             _buildSwitchItem(
//               icon: Icons.play_circle_outline,
//               title: 'Auto-play Trailers',
//               subtitle: 'Automatically play trailers',
//               value: _autoPlayTrailers,
//               onChanged: (value) {
//                 setState(() {
//                   _autoPlayTrailers = value;
//                 });
//               },
//             ),

//             const Divider(color: Color(0xFF2C2C2C), height: 1),

//             // Content Section
//             _buildSectionHeader('Content'),
//             _buildSettingItem(
//               icon: Icons.language_outlined,
//               title: 'Language',
//               subtitle: 'English',
//               onTap: () {
//                 _showComingSoon(context, 'Language Settings');
//               },
//             ),
//             _buildSettingItem(
//               icon: Icons.download_outlined,
//               title: 'Download Quality',
//               subtitle: 'High (1080p)',
//               onTap: () {
//                 _showComingSoon(context, 'Download Quality');
//               },
//             ),
//             _buildSettingItem(
//               icon: Icons.history,
//               title: 'Watch History',
//               subtitle: 'View your watch history',
//               onTap: () {
//                 _showComingSoon(context, 'Watch History');
//               },
//             ),

//             const Divider(color: Color(0xFF2C2C2C), height: 1),

//             // Support Section
//             _buildSectionHeader('Support'),
//             _buildSettingItem(
//               icon: Icons.help_outline,
//               title: 'Help Center',
//               subtitle: 'Get help and support',
//               onTap: () {
//                 _showComingSoon(context, 'Help Center');
//               },
//             ),
//             _buildSettingItem(
//               icon: Icons.info_outline,
//               title: 'About',
//               subtitle: 'Version 1.0.0',
//               onTap: () {
//                 _showAboutDialog(context);
//               },
//             ),
//             _buildSettingItem(
//               icon: Icons.privacy_tip_outlined,
//               title: 'Privacy Policy',
//               subtitle: 'Read our privacy policy',
//               onTap: () {
//                 _showComingSoon(context, 'Privacy Policy');
//               },
//             ),

//             const Divider(color: Color(0xFF2C2C2C), height: 1),

//             // Logout Button
//             Padding(
//               padding: const EdgeInsets.all(20),
//               child: SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: () => _showLogoutDialog(context),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.red[700],
//                     foregroundColor: Colors.white,
//                     padding: const EdgeInsets.symmetric(vertical: 16),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     elevation: 0,
//                   ),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: const [
//                       Icon(Icons.logout, size: 20),
//                       SizedBox(width: 8),
//                       Text(
//                         'Logout',
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),

//             const SizedBox(height: 20),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildSectionHeader(String title) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
//       child: Text(
//         title,
//         style: const TextStyle(
//           color: Colors.white,
//           fontSize: 14,
//           fontWeight: FontWeight.bold,
//           letterSpacing: 0.5,
//         ),
//       ),
//     );
//   }

//   Widget _buildSettingItem({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required VoidCallback onTap,
//   }) {
//     return Material(
//       color: Colors.transparent,
//       child: InkWell(
//         onTap: onTap,
//         child: Container(
//           padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//           child: Row(
//             children: [
//               Container(
//                 padding: const EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFF2C2C2C),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Icon(icon, color: Colors.white, size: 22),
//               ),
//               const SizedBox(width: 16),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 16,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       subtitle,
//                       style: TextStyle(
//                         color: Colors.grey[500],
//                         fontSize: 14,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Icon(
//                 Icons.chevron_right,
//                 color: Colors.grey[600],
//                 size: 24,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildSwitchItem({
//     required IconData icon,
//     required String title,
//     required String subtitle,
//     required bool value,
//     required ValueChanged<bool> onChanged,
//   }) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
//       child: Row(
//         children: [
//           Container(
//             padding: const EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: const Color(0xFF2C2C2C),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(icon, color: Colors.white, size: 22),
//           ),
//           const SizedBox(width: 16),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   title,
//                   style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 16,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   subtitle,
//                   style: TextStyle(
//                     color: Colors.grey[500],
//                     fontSize: 14,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Switch(
//             value: value,
//             onChanged: onChanged,
//             activeColor: Colors.red[700],
//             activeTrackColor: Colors.red[300],
//           ),
//         ],
//       ),
//     );
//   }

//   void _showLogoutDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           backgroundColor: const Color(0xFF2C2C2C),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           title: const Text(
//             'Logout',
//             style: TextStyle(
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           content: const Text(
//             'Are you sure you want to logout?',
//             style: TextStyle(color: Colors.white70),
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: Text(
//                 'Cancel',
//                 style: TextStyle(
//                   color: Colors.grey[400],
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//             ElevatedButton(
//               onPressed: () {
//                 Navigator.pop(context); // ปิด dialog
//                 _performLogout(context);
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.red[700],
//                 foregroundColor: Colors.white,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 elevation: 0,
//               ),
//               child: const Text(
//                 'Logout',
//                 style: TextStyle(fontWeight: FontWeight.bold),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }

//   void _performLogout(BuildContext context) async {
//     try {
//       // Clear SharedPreferences
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.clear();
      
//       // TODO: ถ้าใช้ flutter_secure_storage ให้ uncomment
//       final storage = FlutterSecureStorage();
//       await storage.delete(key: 'auth_token');
//       await storage.deleteAll();
      
//       if (!context.mounted) return;
      
//       // Navigate to login screen (กลับไปหน้าแรกและลบ history ทั้งหมด)
//       Navigator.of(context).pushAndRemoveUntil(
//         MaterialPageRoute(
//           builder: (context) {
//             // TODO: เปลี่ยนเป็นหน้า Login ของคุณ
//             return LoginScreen();
            
//             // ตอนนี้กลับไปหน้าแรกสุด
//         //     return Scaffold(
//         //       backgroundColor: const Color(0xFF121212),
//         //       body: Center(
//         //         child: Column(
//         //           mainAxisAlignment: MainAxisAlignment.center,
//         //           children: const [
//         //             Icon(
//         //               Icons.check_circle_outline,
//         //               color: Colors.green,
//         //               size: 80,
//         //             ),
//         //             SizedBox(height: 24),
//         //             Text(
//         //               'Logged out successfully',
//         //               style: TextStyle(
//         //                 color: Colors.white,
//         //                 fontSize: 24,
//         //                 fontWeight: FontWeight.bold,
//         //               ),
//         //             ),
//         //             SizedBox(height: 8),
//         //             Text(
//         //               'Please login again',
//         //               style: TextStyle(
//         //                 color: Colors.grey,
//         //                 fontSize: 16,
//         //               ),
//         //             ),
//         //           ],
//         //         ),
//         //       ),
//         //     );
//           },
//         ),
//         (route) => false, // ลบ route ทั้งหมด
//       );
      
//     } catch (e) {
//       debugPrint('Error during logout: $e');
      
//       if (!context.mounted) return;
      
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text('Logout error: $e'),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }

//   void _showComingSoon(BuildContext context, String feature) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text('$feature - Coming soon!'),
//         duration: const Duration(seconds: 2),
//       ),
//     );
//   }

//   void _showAboutDialog(BuildContext context) {
//     showDialog(
//       context: context,
//       builder: (BuildContext context) {
//         return AlertDialog(
//           backgroundColor: const Color(0xFF2C2C2C),
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           title: const Text(
//             'About Galleria',
//             style: TextStyle(
//               color: Colors.white,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           content: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: const [
//               Text(
//                 'Version 1.0.0',
//                 style: TextStyle(color: Colors.white70),
//               ),
//               SizedBox(height: 12),
//               Text(
//                 'Your ultimate movie and entertainment companion.',
//                 style: TextStyle(color: Colors.white70),
//               ),
//               SizedBox(height: 12),
//               Text(
//                 '© 2024 Galleria App',
//                 style: TextStyle(color: Colors.grey),
//               ),
//             ],
//           ),
//           actions: [
//             TextButton(
//               onPressed: () => Navigator.pop(context),
//               child: const Text(
//                 'Close',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//             ),
//           ],
//         );
//       },
//     );
//   }
// }










import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:ggez2/Screen/login2_screen.fixed.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = true;
  bool _autoPlayTrailers = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1C1C1C),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Settings',
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Account Section
            _buildSectionHeader('Account'),
            _buildSettingItem(
              icon: Icons.person_outline,
              title: 'Edit Profile',
              subtitle: 'Change your profile information',
              onTap: () {
                _showComingSoon(context, 'Edit Profile');
              },
            ),
            _buildSettingItem(
              icon: Icons.lock_outline,
              title: 'Change Password',
              subtitle: 'Update your password',
              onTap: () {
                _showComingSoon(context, 'Change Password');
              },
            ),
            _buildSettingItem(
              icon: Icons.email_outlined,
              title: 'Email Settings',
              subtitle: 'Manage email preferences',
              onTap: () {
                _showComingSoon(context, 'Email Settings');
              },
            ),

            const Divider(color: Color(0xFF2C2C2C), height: 1),

            // Preferences Section
            _buildSectionHeader('Preferences'),
            _buildSwitchItem(
              icon: Icons.notifications_outlined,
              title: 'Notifications',
              subtitle: 'Enable push notifications',
              value: _notificationsEnabled,
              onChanged: (value) {
                setState(() {
                  _notificationsEnabled = value;
                });
              },
            ),
            // _buildSwitchItem(
            //   icon: Icons.dark_mode_outlined,
            //   title: 'Dark Mode',
            //   subtitle: 'Use dark theme',
            //   value: _darkModeEnabled,
            //   onChanged: (value) {
            //     setState(() {
            //       _darkModeEnabled = value;
            //     });
            //   },
            // ),
            _buildSwitchItem(
              icon: Icons.play_circle_outline,
              title: 'Auto-play Trailers',
              subtitle: 'Automatically play trailers',
              value: _autoPlayTrailers,
              onChanged: (value) {
                setState(() {
                  _autoPlayTrailers = value;
                });
              },
            ),

            const Divider(color: Color(0xFF2C2C2C), height: 1),

            // Content Section
            _buildSectionHeader('Content'),
            _buildSettingItem(
              icon: Icons.language_outlined,
              title: 'Language',
              subtitle: 'English',
              onTap: () {
                _showComingSoon(context, 'Language Settings');
              },
            ),
            _buildSettingItem(
              icon: Icons.download_outlined,
              title: 'Download Quality',
              subtitle: 'High (1080p)',
              onTap: () {
                _showComingSoon(context, 'Download Quality');
              },
            ),
            _buildSettingItem(
              icon: Icons.history,
              title: 'Watch History',
              subtitle: 'View your watch history',
              onTap: () {
                _showComingSoon(context, 'Watch History');
              },
            ),

            const Divider(color: Color(0xFF2C2C2C), height: 1),

            // Support Section
            _buildSectionHeader('Support'),
            _buildSettingItem(
              icon: Icons.help_outline,
              title: 'Help Center',
              subtitle: 'Get help and support',
              onTap: () {
                _showComingSoon(context, 'Help Center');
              },
            ),
            _buildSettingItem(
              icon: Icons.info_outline,
              title: 'About',
              subtitle: 'Version 1.0.0',
              onTap: () {
                _showAboutDialog(context);
              },
            ),
            _buildSettingItem(
              icon: Icons.privacy_tip_outlined,
              title: 'Privacy Policy',
              subtitle: 'Read our privacy policy',
              onTap: () {
                _showComingSoon(context, 'Privacy Policy');
              },
            ),

            const Divider(color: Color(0xFF2C2C2C), height: 1),

            // Logout Button
            Padding(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => _showLogoutDialog(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red[700],
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    elevation: 0,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.logout, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Logout',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 14,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildSettingItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF2C2C2C),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: Colors.white, size: 22),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        color: Colors.grey[500],
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: Colors.grey[600],
                size: 24,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFF2C2C2C),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: Colors.grey[500],
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.red[700],
            activeTrackColor: Colors.red[300],
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF2C2C2C),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Logout',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: const Text(
            'Are you sure you want to logout?',
            style: TextStyle(color: Colors.white70),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: Colors.grey[400],
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context); // ปิด dialog
                _performLogout(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[700],
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Logout',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _performLogout(BuildContext context) async {
    try {
      // ลบข้อมูล session/token
      final prefs = await SharedPreferences.getInstance();
      await prefs.clear(); // ลบข้อมูลทั้งหมด
      // หรือลบเฉพาะ token: await prefs.remove('auth_token');
      
      if (!mounted) return;
      
      // ไปหน้า login และลบ navigation stack ทั้งหมด
      Navigator.of(context).pushNamedAndRemoveUntil(
        '/Login', // ชื่อ route ของหน้า login
        (route) => false, // ลบทุก route ออก
      );
      
      // แสดง snackbar ยืนยัน
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Logged out successfully'),
          backgroundColor: Colors.green,
          duration: Duration(seconds: 2),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Logout failed: $e'),
          backgroundColor: Colors.red,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  void _showComingSoon(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature - Coming soon!'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          backgroundColor: const Color(0xFF2C2C2C),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'About Galleria',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Version 1.0.0',
                style: TextStyle(color: Colors.white70),
              ),
              SizedBox(height: 12),
              Text(
                'Your ultimate movie and entertainment companion.',
                style: TextStyle(color: Colors.white70),
              ),
              SizedBox(height: 12),
              Text(
                '© 2024 Galleria App',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text(
                'Close',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}