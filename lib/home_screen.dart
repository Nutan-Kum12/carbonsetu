import 'package:flutter/material.dart';

class CarbonSetuDashboard extends StatelessWidget {
  const CarbonSetuDashboard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
          ),
          child: Image.asset(
            'assets/images/logo.png',
            width: 32,
            height: 32,
            fit: BoxFit.contain,
          ),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'CarbonSetu',
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'Field monitoring',
              style: TextStyle(
                color: Colors.grey,
                fontSize: 12,
              ),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            child: Row(
              children: [
                Icon(Icons.sync, color: Colors.grey[600], size: 20),
                const SizedBox(width: 4),
                Text(
                  'Syncing',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Agent Profile Card
            _buildAgentProfileCard(),
            const SizedBox(height: 20),
            
            // Assigned Projects
            _buildSectionHeader('Assigned Projects'),
            const SizedBox(height: 12),
            _buildProjectCard(),
            const SizedBox(height: 20),
            
            // Quick Actions
            _buildSectionHeader('Quick Actions'),
            const SizedBox(height: 12),
            _buildQuickActions(),
            const SizedBox(height: 20),
            
            // Assigned Tasks
            _buildSectionHeader('Assigned Tasks', hasAction: true),
            const SizedBox(height: 12),
            _buildTasksList(),
            const SizedBox(height: 20),
            
            // Recent Submissions
            _buildSectionHeader('Recent Submissions'),
            const SizedBox(height: 12),
            _buildRecentSubmissions(),
            const SizedBox(height: 20),
            
            // Data Sync Status
            _buildSectionHeader('Data Sync Status'),
            const SizedBox(height: 12),
            _buildDataSyncStatus(),
            const SizedBox(height: 20),
            
            // Current Conditions
            _buildCurrentConditions(),
            const SizedBox(height: 20),
            
            // Recent Activity
            _buildSectionHeader('Recent Activity'),
            const SizedBox(height: 12),
            _buildRecentActivity(),
            const SizedBox(height: 20),
            
            // Performance Dashboard
            _buildPerformanceDashboard(),
            const SizedBox(height: 20),
            
            // Equipment Status
            _buildSectionHeader('Equipment Status'),
            const SizedBox(height: 12),
            _buildEquipmentStatus(),
            const SizedBox(height: 80),
          ],
        ),
      ),
      
    );
  }

  Widget _buildAgentProfileCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: Colors.grey[300],
                child: const Icon(Icons.person, color: Colors.grey),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Field Agent #FA-2847',
                      style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    Text(
                      'Active',
                      style: TextStyle(color: Colors.green, fontSize: 12),
                    ),
                    Text(
                      'Region: Northern Plains',
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildStatItem('24', 'Sites'),
              _buildStatItem('8.7', 'Avg Score'),
              _buildStatItem('156', 'Tasks Completed'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildSectionHeader(String title, {bool hasAction = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (hasAction)
          TextButton(
            onPressed: () {},
            child: const Text(
              '5 Due Soon',
              style: TextStyle(color: Colors.orange, fontSize: 12),
            ),
          ),
      ],
    );
  }

  Widget _buildProjectCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.teal, Colors.green],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Carbon Sequestration Study',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Refor',
                style: TextStyle(color: Colors.white, fontSize: 12),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(
            'Project ID: CS-2024-NP-001',
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
          Text(
            'Lead: Dr. Sarah Clark, Grimaldi Forest',
            style: TextStyle(color: Colors.white70, fontSize: 12),
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Icon(Icons.schedule, color: Colors.white70, size: 14),
              SizedBox(width: 4),
              Text(
                'Due: Dec 15, 2024',
                style: TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions() {
    return Row(
      children: [
        Expanded(child: _buildActionButton(Icons.camera_alt, 'Upload Image', 'Geotagged photos')),
        const SizedBox(width: 12),
        Expanded(child: _buildActionButton(Icons.videocam, 'Drone Video', 'Aerial footage')),
      ],
    );
  }

  Widget _buildActionButton(IconData icon, String title, String subtitle) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: Colors.blue),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          Text(
            subtitle,
            style: const TextStyle(color: Colors.grey, fontSize: 11),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildTasksList() {
    final tasks = [
      {'title': 'Soil Carbon Analysis - Plot 7A', 'status': 'In Progress', 'color': Colors.blue},
      {'title': 'Vegetation Survey - Sector 12', 'status': 'Not Started', 'color': Colors.grey},
      {'title': 'Water Quality Assessment', 'status': 'Completed', 'color': Colors.green},
      {'title': 'Biodiversity Documentation', 'status': 'Review', 'color': Colors.orange},
    ];

    return Column(
      children: tasks.map((task) => _buildTaskItem(task)).toList(),
    );
  }

  Widget _buildTaskItem(Map<String, dynamic> task) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            width: 4,
            height: 30,
            decoration: BoxDecoration(
              color: task['color'],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  task['title'],
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                Text(
                  task['status'],
                  style: TextStyle(color: task['color'], fontSize: 12),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildRecentSubmissions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildSubmissionIcon(Colors.green, Icons.image),
        _buildSubmissionIcon(Colors.orange, Icons.warning),
        _buildSubmissionIcon(Colors.blue, Icons.videocam),
        _buildSubmissionIcon(Colors.red, Icons.sensors),
      ],
    );
  }

  Widget _buildSubmissionIcon(Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Icon(icon, color: color, size: 24),
    );
  }

  Widget _buildDataSyncStatus() {
    return Column(
      children: [
        _buildSyncItem('Cloud Storage', '156 MB', Colors.green, true),
        _buildSyncItem('Local Storage', '89 MB', Colors.blue, false),
        _buildSyncItem('Pending Upload', '12 MB', Colors.orange, false),
      ],
    );
  }

  Widget _buildSyncItem(String title, String size, Color color, bool synced) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(
              synced ? Icons.cloud_done : Icons.storage,
              color: color,
              size: 16,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Text(
            size,
            style: const TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildCurrentConditions() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Colors.blue, Colors.lightBlue],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(12),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Current Conditions',
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('22°C', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  Text('Partly Cloudy', style: TextStyle(color: Colors.white70)),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('65%', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  Text('Humidity', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ],
          ),
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('UV Index: Moderate', style: TextStyle(color: Colors.white70, fontSize: 12)),
              Text('Visibility: 15 km', style: TextStyle(color: Colors.white70, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRecentActivity() {
    final activities = [
      {'icon': Icons.analytics, 'text': 'Soil sample analysis approved for Plot 7A', 'time': '2 hours ago', 'color': Colors.green},
      {'icon': Icons.forest, 'text': 'Drone footage uploaded for vegetation survey', 'time': '4 hours ago', 'color': Colors.blue},
      {'icon': Icons.assignment, 'text': 'New task assigned: Water quality assessment', 'time': '6 hours ago', 'color': Colors.orange},
      {'icon': Icons.cloud_upload, 'text': 'Data synchronized with cloud storage', 'time': '1 day ago', 'color': Colors.purple},
    ];

    return Column(
      children: activities.map((activity) => _buildActivityItem(activity)).toList(),
    );
  }

  Widget _buildActivityItem(Map<String, dynamic> activity) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: activity['color'].withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              activity['icon'],
              color: activity['color'],
              size: 16,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  activity['text'],
                  style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                ),
                Text(
                  activity['time'],
                  style: const TextStyle(color: Colors.grey, fontSize: 11),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPerformanceDashboard() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "This Week's Performance",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildPerformanceMetric('9.4%', 'Task Completion', Colors.green),
              _buildPerformanceMetric('4.8', 'Quality Score', Colors.blue),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'Data Accuracy',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
          const SizedBox(height: 8),
          _buildProgressBar('88%', Colors.green),
          const SizedBox(height: 8),
          const Text(
            'Timeliness',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
          const SizedBox(height: 8),
          _buildProgressBar('92%', Colors.blue),
          const SizedBox(height: 8),
          const Text(
            'Coverage',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
          ),
          const SizedBox(height: 8),
          _buildProgressBar('76%', Colors.orange),
        ],
      ),
    );
  }

  Widget _buildPerformanceMetric(String value, String label, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildProgressBar(String percentage, Color color) {
    double progress = double.parse(percentage.replaceAll('%', '')) / 100;
    return Row(
      children: [
        Expanded(
          child: Container(
            height: 6,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(3),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: progress,
              child: Container(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          percentage,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _buildEquipmentStatus() {
    return Row(
      children: [
        Expanded(child: _buildEquipmentItem('Camera', Icons.camera_alt, Colors.blue, 'Battery: 85%')),
        const SizedBox(width: 12),
        Expanded(child: _buildEquipmentItem('Drone', Icons.flight, Colors.green, 'Ready')),
        const SizedBox(width: 12),
        Expanded(child: _buildEquipmentItem('Sensors', Icons.sensors, Colors.orange, 'Calibrating')),
        const SizedBox(width: 12),
        Expanded(child: _buildEquipmentItem('Test Kit', Icons.science, Colors.purple, 'Stocked')),
      ],
    );
  }

  Widget _buildEquipmentItem(String title, IconData icon, Color color, String status) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 8),
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12),
          ),
          Text(
            status,
            style: TextStyle(color: color, fontSize: 10),
          ),
        ],
      ),
    );
  }
}