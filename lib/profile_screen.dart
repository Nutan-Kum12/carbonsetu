import 'package:flutter/material.dart';
import 'user_storage.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool twoFactorEnabled = true;
  bool autoSyncEnabled = true;
  bool emailNotifications = true;
  bool pushNotifications = true;
  bool soundAlerts = false;
  bool darkMode = false;
  bool hapticFeedback = true;
  bool dataPrivacyEnabled = true;

  // User data from storage
  String workerName = "Loading...";
  String workerId = "Loading...";
  String workerEmail = "Loading...";
  String companyName = "Loading...";

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final name = await UserStorage.getWorkerName();
    final id = await UserStorage.getWorkerId();
    final email = await UserStorage.getWorkerEmail();
    final company = await UserStorage.getCompanyName();

    setState(() {
      workerName = name ?? "Field Worker";
      workerId = id ?? "WKR-UNKNOWN";
      workerEmail = email ?? "worker@company.com";
      companyName = company ?? "Company Name";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        title: Text(
          'Profile & Settings',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Container(
            margin: EdgeInsets.only(right: 8),
            child: Stack(
              children: [
                Icon(Icons.notifications, color: Colors.black),
                Positioned(
                  right: 0,
                  top: 0,
                  child: Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.red,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
           _buildProfileCard(
            name: workerName,
            fieldId: workerId,
            role: "Field Worker",
            organization: companyName,
            activeProjects: 12,
            certificationStatus: "Active",
            expiryDate: "Dec 2024",
            imageUrl:
                "https://i.pravatar.cc/150?img=3", // example avatar
          ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: _buildStatCard(
                    Icons.check_circle,
                    Colors.green,
                    "Completed",
                    "847",
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    Icons.access_time,
                    Colors.orange,
                    "Pending",
                    "23",
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    Icons.star,
                    Colors.amber,
                    "Rating",
                    "4.9",
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            _buildAccountSecurity(),
            SizedBox(height: 24),
            _buildSyncSettings(),
            SizedBox(height: 24),
            _buildDeviceInformation(),
            SizedBox(height: 24),
            _buildSystemPerformance(),
            SizedBox(height: 24),
            _buildNotificationsPreferences(),
            SizedBox(height: 24),
            _buildDataManagement(),
            SizedBox(height: 24),
            _buildHelpSupport(),
            SizedBox(height: 24),
            _buildAppPreferences(),
            SizedBox(height: 24),
            _buildLegalPrivacy(),
            SizedBox(height: 24),
            _buildLogoutButton(),
            SizedBox(height: 80),
          ],
        ),
      ),
    );
  }

    Widget _buildProfileCard({
    required String name,
    required String fieldId,
    required String role,
    required String organization,
    required int activeProjects,
    required String certificationStatus,
    required String expiryDate,
    required String imageUrl,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // --- Top Row with Avatar & Info ---
          Row(
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundImage: NetworkImage(imageUrl),
                  ),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.blue,
                      ),
                      child: const Icon(Icons.camera_alt,
                          color: Colors.white, size: 16),
                    ),
                  )
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Field ID: $fieldId",
                      style: const TextStyle(color: Colors.grey),
                    ),
                    Text(
                      role,
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
              ),
            ],
          ),

          // const Divider(height: 32),
          SizedBox(height: 16),

          // --- Organization & Projects ---
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Organization",
                      style: TextStyle(color: Colors.grey)),
                  Text(
                    organization,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  const Text("Active Projects",
                      style: TextStyle(color: Colors.grey)),
                  Text(
                    "$activeProjects",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: Colors.blue),
                  ),
                ],
              ),
            ],
          ),

          const SizedBox(height: 16),

          // --- Certification Status Box ---
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue[50],
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text("Certification Status",
                        style: TextStyle(color: Colors.blue)),
                    Text(
                      "Expires: $expiryDate",
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ],
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.green[100],
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    certificationStatus,
                    style: const TextStyle(
                        color: Colors.green, fontWeight: FontWeight.bold),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    IconData icon,
    Color iconColor,
    String label,
    String value,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: iconColor, size: 32),
          const SizedBox(height: 8),
          Text(
            label,
            style: const TextStyle(fontSize: 16, color: Colors.black87),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatColumn(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.blue,
          ),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.grey[600], fontSize: 12),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildAccountSecurity() {
    return _buildSection(
      'Account Security',
      'Manage your account security settings',
      [
        _buildListTile(
          Icons.security,
          'Change Password',
          'Strong Password Required',
          onTap: () {},
        ),
        _buildListTile(
          Icons.security,
          'Change Pin',
          'Last changed 30 days ago',
          onTap: () {},
        ),
        _buildSwitchTile(
          Icons.verified_user,
          'Two-Factor Authentication',
          'Extra security for your account',
          twoFactorEnabled,
          (value) => setState(() => twoFactorEnabled = value),
        ),
      ],
    );
  }

  Widget _buildSyncSettings() {
    return _buildSection('Sync Settings', 'Configure data synchronization', [
      _buildSwitchTile(
        Icons.sync,
        'Auto-sync on Wi-Fi only',
        'Save mobile data usage',
        autoSyncEnabled,
        (value) => setState(() => autoSyncEnabled = value),
      ),
      _buildListTile(
        Icons.backup,
        'Backup Status',
        'Last backup: 2 hours ago',
        trailing: Container(
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.green.withOpacity(0.1),
            borderRadius: BorderRadius.circular(4),
          ),
          child: Text(
            'Active',
            style: TextStyle(
              color: Colors.green,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    ]);
  }

  Widget _buildDeviceInformation() {
    return _buildSection(
      'Device Information',
      'Device details and specifications',
      [
        _buildInfoTile('App Version', 'v8.4.1'),
        _buildInfoTile('Device Model', 'iPhone 14 Pro'),
        _buildInfoTile('iOS Version', '16.4'),
        _buildInfoTile('GPS Status', 'Active', valueColor: Colors.green),
      ],
    );
  }

  Widget _buildSystemPerformance() {
    return _buildSection(
      'System Performance',
      'Monitor app and system performance',
      [
        _buildPerformanceItem('Battery Usage', '12%', 0.12, Colors.green),
        _buildPerformanceItem('Storage Used', '2.4 GB', 0.65, Colors.orange),
        _buildPerformanceItem('Memory Usage', '890 MB', 0.45, Colors.blue),
        _buildPerformanceItem('Network Usage', '156 MB', 0.25, Colors.purple),
      ],
    );
  }

  Widget _buildNotificationsPreferences() {
    return _buildSection(
      'Notifications & Preferences',
      'Customize your notification settings',
      [
        _buildSwitchTile(
          Icons.email,
          'Email Notifications',
          'Receive updates via email',
          emailNotifications,
          (value) => setState(() => emailNotifications = value),
        ),
        _buildSwitchTile(
          Icons.push_pin,
          'Push Notifications',
          'Real-time alerts and updates',
          pushNotifications,
          (value) => setState(() => pushNotifications = value),
        ),
        _buildSwitchTile(
          Icons.volume_up,
          'Sound Alerts',
          'Audio notifications',
          soundAlerts,
          (value) => setState(() => soundAlerts = value),
        ),
        _buildExpandableSection('Notification Categories', [
          'Task reminders',
          'Data sync updates',
          'Security alerts',
        ]),
      ],
    );
  }

  Widget _buildDataManagement() {
    return _buildSection('Data Management', 'Manage your stored data', [
      _buildDataItem('Local Data', '1.2 GB', Colors.blue),
      _buildDataItem('Cache Data', '456 MB', Colors.orange, showClear: true),
      _buildDataItem('Sync Queue', '23 items', Colors.green, showClear: true),
    ]);
  }

  Widget _buildHelpSupport() {
    return _buildSection('Help & Support', 'Get assistance and report issues', [
      _buildListTile(
        Icons.help_outline,
        'Report an Issue',
        'Get help with problems',
        onTap: () {},
      ),
      _buildListTile(
        Icons.assignment,
        'Feedback System',
        'Share your thoughts',
        onTap: () {},
      ),
      _buildListTile(
        Icons.business,
        'Contact Organization',
        'Reach out to your admin',
        onTap: () {},
      ),
      _buildListTile(
        Icons.help,
        'Frequently Asked Questions',
        'Common questions and answers',
        onTap: () {},
      ),
      _buildListTile(
        Icons.support,
        'Quick Support',
        '',
        trailing: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            minimumSize: Size(80, 32),
          ),
          child: Text('Get Support'),
        ),
      ),
    ]);
  }

  Widget _buildAppPreferences() {
    return _buildSection('App Preferences', 'Customize your app experience', [
      _buildSwitchTile(
        Icons.dark_mode,
        'Dark Mode',
        'Use dark theme',
        darkMode,
        (value) => setState(() => darkMode = value),
      ),
      _buildListTile(Icons.language, 'Language', 'English (US)', onTap: () {}),
      _buildListTile(
        Icons.access_time,
        'Time Zone',
        'GMT-5 (EST)',
        onTap: () {},
      ),
      _buildSwitchTile(
        Icons.vibration,
        'Haptic Feedback',
        'Vibration on interactions',
        hapticFeedback,
        (value) => setState(() => hapticFeedback = value),
      ),
    ]);
  }

  Widget _buildLegalPrivacy() {
    return _buildSection(
      'Legal & Privacy',
      'Privacy settings and legal information',
      [
        _buildListTile(
          Icons.privacy_tip,
          'Privacy Policy',
          'Read our privacy policy',
          onTap: () {},
        ),
        _buildListTile(
          Icons.description,
          'Terms of Service',
          'View terms and conditions',
          onTap: () {},
        ),
        _buildListTile(
          Icons.copyright,
          'Open Source Licenses',
          'Third-party licenses',
          onTap: () {},
        ),
        _buildSwitchTile(
          Icons.shield,
          'Data Privacy Controls',
          'Enhanced privacy protection',
          dataPrivacyEnabled,
          (value) => setState(() => dataPrivacyEnabled = value),
        ),
      ],
    );
  }

  Widget _buildSection(String title, String subtitle, List<Widget> children) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
                if (subtitle.isNotEmpty)
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey[600], fontSize: 12),
                  ),
              ],
            ),
          ),
          ...children,
        ],
      ),
    );
  }

  Widget _buildListTile(
    IconData icon,
    String title,
    String subtitle, {
    VoidCallback? onTap,
    Widget? trailing,
  }) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.blue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Colors.blue, size: 20),
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
      subtitle: subtitle.isNotEmpty
          ? Text(subtitle, style: TextStyle(fontSize: 12))
          : null,
      trailing: trailing ?? Icon(Icons.chevron_right, color: Colors.grey),
      onTap: onTap,
    );
  }

  Widget _buildSwitchTile(
    IconData icon,
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return ListTile(
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.blue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, color: Colors.blue, size: 20),
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
      subtitle: Text(subtitle, style: TextStyle(fontSize: 12)),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeColor: Colors.blue,
      ),
    );
  }

  Widget _buildInfoTile(String title, String value, {Color? valueColor}) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
          Text(
            value,
            style: TextStyle(
              color: valueColor ?? Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceItem(
    String title,
    String value,
    double progress,
    Color color,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
              Text(value, style: TextStyle(fontWeight: FontWeight.w500)),
            ],
          ),
          SizedBox(height: 4),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey[200],
            valueColor: AlwaysStoppedAnimation<Color>(color),
          ),
        ],
      ),
    );
  }

  Widget _buildDataItem(
    String title,
    String size,
    Color color, {
    bool showClear = false,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
          ),
          Text(size, style: TextStyle(fontWeight: FontWeight.w500)),
          if (showClear) ...[
            SizedBox(width: 8),
            TextButton(
              onPressed: () {},
              child: Text('Clear', style: TextStyle(color: Colors.blue)),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildExpandableSection(String title, List<String> items) {
    return ExpansionTile(
      leading: Container(
        padding: EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.blue.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(Icons.category, color: Colors.blue, size: 20),
      ),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w500)),
      children: items
          .map(
            (item) => Padding(
              padding: EdgeInsets.only(left: 72, right: 16, bottom: 8),
              child: Row(
                children: [
                  Icon(Icons.circle, size: 6, color: Colors.grey),
                  SizedBox(width: 8),
                  Text(item),
                ],
              ),
            ),
          )
          .toList(),
    );
  }

  Widget _buildLogoutButton() {
    return Container(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          // Show logout confirmation dialog
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: Text('Logout'),
              content: Text('Are you sure you want to logout?'),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text('Cancel'),
                ),
                ElevatedButton(
                  onPressed: () async {
                    // Clear user data from storage
                    await UserStorage.clearUserData();
                    
                    // Clear the entire navigation stack and go to login
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/login',
                      (route) => false,
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                  ),
                  child: Text('Logout'),
                ),
              ],
            ),
          );
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          padding: EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        child: Text(
          'Logout',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
