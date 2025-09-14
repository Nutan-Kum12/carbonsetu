import 'package:flutter/material.dart';

class SubmissionHistoryPage extends StatefulWidget {
  @override
  _SubmissionHistoryPageState createState() => _SubmissionHistoryPageState();
}

class _SubmissionHistoryPageState extends State<SubmissionHistoryPage> {
  bool isGridView = false;
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Icon(Icons.menu, color: Colors.black),
        title: Text(
          'Submission History',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          Icon(Icons.notifications, color: Colors.black),
          SizedBox(width: 8),
          CircleAvatar(
            radius: 16,
            backgroundColor: Colors.blue,
            child: Text('U', style: TextStyle(color: Colors.white, fontSize: 14)),
          ),
          SizedBox(width: 16),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Search and Filters Section
            Container(
              color: Colors.white,
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  // Search Bar
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.grey[100],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Search submissions...',
                        border: InputBorder.none,
                        prefixIcon: Icon(Icons.search, color: Colors.grey),
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  
                  // Filter Row
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildFilterChip('All Projects', Icons.keyboard_arrow_down),
                        SizedBox(width: 8),
                        _buildFilterChip('Data Type', Icons.keyboard_arrow_down),
                        SizedBox(width: 8),
                        _buildFilterChip('Status', Icons.keyboard_arrow_down),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  
                  // Stats Row
                  Row(
                    children: [
                      _buildStatCard('24', 'Total'),
                      SizedBox(width: 16),
                      _buildStatCard('8', 'Pending', Colors.orange),
                      SizedBox(width: 16),
                      _buildStatCard('14', 'Approved', Colors.green),
                      SizedBox(width: 16),
                      _buildStatCard('2', 'Rejected', Colors.red),
                    ],
                  ),
                  SizedBox(height: 16),
                  
                  // Active Filters and Clear All
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        Text('Active Filters:', style: TextStyle(color: Colors.blue, fontSize: 12)),
                        SizedBox(width: 8),
                        _buildActiveFilter('Project Alpha'),
                        SizedBox(width: 8),
                        _buildActiveFilter('Images'),
                        SizedBox(width: 16),
                        TextButton(
                          onPressed: () {},
                          child: Text('Clear All', style: TextStyle(color: Colors.blue)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            
            // Submissions Header
            Container(
              color: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Row(
                children: [
                  Text('24 submissions'),
                  SizedBox(width: 8),
                  Text('•', style: TextStyle(color: Colors.grey)),
                  SizedBox(width: 8),
                  Text('Last updated 2 min ago', style: TextStyle(color: Colors.grey)),
                  Spacer(),
                  IconButton(
                    onPressed: () => setState(() => isGridView = !isGridView),
                    icon: Icon(isGridView ? Icons.view_list : Icons.view_module),
                  ),
                ],
              ),
            ),
            
            // Submissions List
            _buildSubmissionCard(
              'field_survey_image_001.jpg',
              'Pending',
              Colors.orange,
              'Project Alpha • Environmental Survey',
              'Today, 2:34 PM',
              'John Smith',
              mlScore: 87,
              icon: Icons.image,
              iconColor: Colors.blue,
            ),
            _buildSubmissionCard(
              'water_quality_data.csv',
              'Approved',
              Colors.green,
              'Project Beta • Water Analysis',
              'Yesterday, 4:12 PM',
              'Sarah Johnson',
              verifiedBy: 'Dr. Wilson',
              blockchain: true,
              icon: Icons.table_chart,
              iconColor: Colors.green,
            ),
            _buildSubmissionCard(
              'drone_footage_site_b.mp4',
              'Rejected',
              Colors.red,
              'Project Gamma • Aerial Survey',
              '2 days ago, 10:45 AM',
              'Mike Chen',
              errorMessage: 'Poor video quality. Please re-record with better lighting conditions.',
              icon: Icons.videocam,
              iconColor: Colors.purple,
            ),
            _buildSubmissionCard(
              'soil_analysis_report.pdf',
              'Pending',
              Colors.orange,
              'Project Alpha • Soil Testing',
              '3 days ago, 1:20 PM',
              'Lisa Wong',
              fileSize: '2.4 MB • 24 pages',
              icon: Icons.picture_as_pdf,
              iconColor: Colors.red,
            ),
            _buildSubmissionCard(
              'wildlife_observation_001.jpg',
              'Approved',
              Colors.green,
              'Project Delta • Wildlife Survey',
              '1 week ago, 6:30 AM',
              'Tom Rodriguez',
              gpsCoordinates: '40.7128°N, 74.0060°W',
              icon: Icons.image,
              iconColor: Colors.blue,
            ),
            
            // Load More Button
            Padding(
              padding: EdgeInsets.all(16),
              child: TextButton(
                onPressed: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.keyboard_arrow_down),
                    Text('Load More Submissions (16 remaining)'),
                  ],
                ),
              ),
            ),
            
            // Recent Activity Section
            Container(
              color: Colors.white,
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Recent Activity', style: TextStyle(fontWeight: FontWeight.w600)),
                  SizedBox(height: 12),
                  _buildActivityItem(
                    Icons.check_circle,
                    Colors.green,
                    'Dr. Wilson approved your submission',
                    'water_quality_data.csv • 2 hours ago',
                  ),
                  _buildActivityItem(
                    Icons.upload_file,
                    Colors.blue,
                    'Sarah Johnson uploaded a new file',
                    'temperature_readings.xlsx • 4 hours ago',
                  ),
                  _buildActivityItem(
                    Icons.comment,
                    Colors.orange,
                    'Prof. Martinez added a comment',
                    'field_survey_image_001.jpg • 6 hours ago',
                  ),
                ],
              ),
            ),
            SizedBox(height: 8),
            Container(
              color: Colors.white,
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Quick Actions', style: TextStyle(fontWeight: FontWeight.w600)),
                  SizedBox(height: 12),
                  _buildQuickActions('Quick Actions'),
                ],
              ),
            ),
            SizedBox(height: 80), // Add bottom padding for FAB
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          FloatingActionButton(
            onPressed: () {},
            backgroundColor: Colors.blue,
            child: Icon(Icons.add),
          ),
          SizedBox(height: 8),
        ],
      ),
    );
  }
  
  Widget _buildFilterChip(String label, IconData icon) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: TextStyle(fontSize: 12)),
          SizedBox(width: 4),
          Icon(icon, size: 16, color: Colors.grey),
        ],
      ),
    );
  }
  
  Widget _buildStatCard(String number, String label, [Color? color]) {
    return Expanded(
      child: Column(
        children: [
          Text(
            number,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color ?? Colors.black,
            ),
          ),
          Text(
            label,
            style: TextStyle(fontSize: 12, color: Colors.grey),
          ),
        ],
      ),
    );
  }
  
  Widget _buildActiveFilter(String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: Colors.blue[50],
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: TextStyle(color: Colors.blue, fontSize: 11)),
          SizedBox(width: 4),
          Icon(Icons.close, size: 12, color: Colors.blue),
        ],
      ),
    );
  }
  
  Widget _buildSubmissionCard(
    String filename,
    String status,
    Color statusColor,
    String project,
    String timestamp,
    String author, {
    int? mlScore,
    String? verifiedBy,
    bool blockchain = false,
    String? errorMessage,
    String? fileSize,
    String? gpsCoordinates,
    required IconData icon,
    required Color iconColor,
  }) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: [
          BoxShadow(
            color: Colors.grey[200]!,
            blurRadius: 2,
            offset: Offset(0, 1),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: iconColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Icon(icon, color: iconColor, size: 20),
              ),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            filename,
                            style: TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: statusColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            status,
                            style: TextStyle(
                              color: statusColor,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      project,
                      style: TextStyle(color: Colors.grey, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          
          Row(
            children: [
              Icon(Icons.access_time, size: 14, color: Colors.grey),
              SizedBox(width: 4),
              Text(timestamp, style: TextStyle(fontSize: 12, color: Colors.grey)),
              SizedBox(width: 16),
              Icon(Icons.person, size: 14, color: Colors.grey),
              SizedBox(width: 4),
              Text(author, style: TextStyle(fontSize: 12, color: Colors.grey)),
            ],
          ),
          
          if (mlScore != null) ...[
            SizedBox(height: 8),
            Row(
              children: [
                Text('ML Score:', style: TextStyle(fontSize: 12)),
                SizedBox(width: 8),
                Container(
                  width: 60,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.grey[200],
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: FractionallySizedBox(
                    widthFactor: mlScore / 100,
                    alignment: Alignment.centerLeft,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 8),
                Text('$mlScore%', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
              ],
            ),
          ],
          
          if (verifiedBy != null) ...[
            SizedBox(height: 8),
            Text('Verified by: $verifiedBy', style: TextStyle(fontSize: 12)),
          ],
          
          if (blockchain) ...[
            SizedBox(height: 8),
            Row(
              children: [
                Icon(Icons.verified, size: 14, color: Colors.green),
                SizedBox(width: 4),
                Text('Blockchain verified', style: TextStyle(fontSize: 12, color: Colors.green)),
                SizedBox(width: 8),
                Text('• Hash: 0x7a8f...', style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ],
          
          if (errorMessage != null) ...[
            SizedBox(height: 8),
            Container(
              padding: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red[50],
                borderRadius: BorderRadius.circular(4),
              ),
              child: Row(
                children: [
                  Icon(Icons.warning, size: 16, color: Colors.red),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      errorMessage,
                      style: TextStyle(fontSize: 12, color: Colors.red[700]),
                    ),
                  ),
                ],
              ),
            ),
          ],
          
          if (fileSize != null) ...[
            SizedBox(height: 8),
            Text('Size: $fileSize', style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
          
          if (gpsCoordinates != null) ...[
            SizedBox(height: 8),
            Text('GPS: $gpsCoordinates', style: TextStyle(fontSize: 12, color: Colors.grey)),
          ],
          
          SizedBox(height: 12),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.visibility, size: 16),
                  label: Text('Quick View'),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    minimumSize: Size(0, 32),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.share, size: 16),
                  label: Text('Share'),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    minimumSize: Size(0, 32),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: Icon(Icons.download, size: 16),
                  label: Text('Download'),
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    minimumSize: Size(0, 32),
                  ),
                ),
                if (errorMessage != null)
                  TextButton.icon(
                    onPressed: () {},
                    icon: Icon(Icons.refresh, size: 16),
                    label: Text('Resubmit'),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.symmetric(horizontal: 8),
                      minimumSize: Size(0, 32),
                    ),
                  ),
                SizedBox(width: 16),
                TextButton(
                  onPressed: () {},
                  child: Text('View Details'),
                  style: TextButton.styleFrom(
                    minimumSize: Size(0, 32),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildActivityItem(IconData icon, Color color, String title, String subtitle) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontSize: 12)),
                Text(subtitle, style: TextStyle(fontSize: 11, color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(String label)
  {
    return
      Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.add),
                label: Text('New Upload'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                ),
              ),
              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.download),
                label: Text('Bulk Export'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.grey[600],
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          );

             
  }
}