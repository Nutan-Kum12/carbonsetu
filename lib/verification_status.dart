import 'package:flutter/material.dart';

class VerificationStatusScreen extends StatelessWidget {
  const VerificationStatusScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Verification Status"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // Progress Card
            _progressCard(),

            const SizedBox(height: 20),

            // Verification Stages
            _sectionTitle("Verification Stages"),
            _buildVerificationStagesWithLines(),

            const SizedBox(height: 20),

            // Activity Timeline
            _sectionTitle("Activity Timeline"),
            _timelineTile("Review Started", "2 days ago", "Government reviewer has been assigned."),
            _timelineTile("ML Verification Completed", "3 days ago", "All documents passed checks."),
            _timelineTile("Documents Uploaded", "3 days ago", "3 files • 2.4 MB total"),
            _timelineTile("Verification Started", "3 days ago", "Session ID: VS-2024-031501"),

            const SizedBox(height: 20),

            // Document Status
            _sectionTitle("Document Status"),
            _docTile("Government ID", "Driver’s License", true),
            _docTile("Proof of Address", "Utility Bill", true),
            _docTile("Selfie Photo", "Live capture", false),

            const SizedBox(height: 20),

            // Security & Privacy
            _sectionTitle("Security & Privacy"),
            _infoTile(Icons.lock, "Data Protection", "All documents encrypted with AES-256."),
            _infoTile(Icons.verified_user, "Secure Processing", "Verified through secure channels."),
            _infoTile(Icons.timer, "Data Retention", "Deleted 30 days after completion."),

            const SizedBox(height: 20),

            // Help Section
            _sectionTitle("Need Help?"),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _helpButton(Icons.chat, "Live Chat"),
                _helpButton(Icons.call, "Call Support"),
                _helpButton(Icons.email, "Email Us"),
                _helpButton(Icons.help, "FAQ"),
              ],
            ),

            const SizedBox(height: 20),

            // Notifications
            _sectionTitle("Notification Preferences"),
            SwitchListTile(
              title: const Text("Push Notifications"),
              value: true,
              onChanged: (v) {},
            ),
            SwitchListTile(
              title: const Text("Email Updates"),
              value: true,
              onChanged: (v) {},
            ),
            SwitchListTile(
              title: const Text("SMS Alerts"),
              value: false,
              onChanged: (v) {},
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: () {},
              child: const Text("Download Status Report"),
            ),
            OutlinedButton(
              onPressed: () {},
              child: const Text("Share Verification Link"),
            ),
          ],
        ),
      ),
    );
  }

  // Widgets

  Widget _progressCard() {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Verification in Progress",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text("Started on March 15, 2024"),
            const SizedBox(height: 16),
            LinearProgressIndicator(
              value: 0.75,
              minHeight: 8,
              borderRadius: BorderRadius.circular(8),
            ),
            const SizedBox(height: 8),
            const Text("Overall Progress: 75%"),
          ],
        ),
      ),
    );
  }

  Widget _buildVerificationStagesWithLines() {
    final stages = [
      {"title": "Documents Submitted", "status": "Completed", "completed": true, "description": "All required documents uploaded"},
      {"title": "ML Verification", "status": "Completed", "completed": true, "description": "Automated verification passed"},
      {"title": "Government Review", "status": "In Progress", "completed": false, "description": "Under manual review"},
      {"title": "Final Approval", "status": "Pending", "completed": false, "description": "Awaiting final confirmation"},
    ];

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Column(
        children: List.generate(stages.length, (index) {
          final stage = stages[index];
          final isLast = index == stages.length - 1;
          
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Timeline indicators with connecting lines
              Column(
                children: [
                  // Stage indicator circle
                  Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: stage["completed"] as bool 
                          ? Colors.green 
                          : (stage["status"] == "In Progress" ? Colors.orange : Colors.grey[300]),
                      border: Border.all(
                        color: stage["completed"] as bool 
                            ? Colors.green 
                            : (stage["status"] == "In Progress" ? Colors.orange : Colors.grey[400]!),
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      stage["completed"] as bool 
                          ? Icons.check 
                          : (stage["status"] == "In Progress" ? Icons.access_time : Icons.circle),
                      size: 14,
                      color: stage["completed"] as bool 
                          ? Colors.white 
                          : (stage["status"] == "In Progress" ? Colors.white : Colors.grey[600]),
                    ),
                  ),
                  // Connecting line
                  if (!isLast)
                    Container(
                      width: 2,
                      height: 40,
                      color: stage["completed"] as bool 
                          ? Colors.green 
                          : Colors.grey[300],
                    ),
                ],
              ),
              SizedBox(width: 16),
              // Stage content
              Expanded(
                child: Container(
                  padding: EdgeInsets.only(bottom: isLast ? 0 : 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            stage["title"] as String,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: stage["completed"] as bool ? Colors.black : Colors.grey[700],
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: stage["completed"] as bool 
                                  ? Colors.green.withOpacity(0.1)
                                  : (stage["status"] == "In Progress" 
                                      ? Colors.orange.withOpacity(0.1) 
                                      : Colors.grey.withOpacity(0.1)),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              stage["status"] as String,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: stage["completed"] as bool 
                                    ? Colors.green[700]
                                    : (stage["status"] == "In Progress" 
                                        ? Colors.orange[700] 
                                        : Colors.grey[600]),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4),
                      Text(
                        stage["description"] as String,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                      if (stage["status"] == "In Progress") ...[
                        SizedBox(height: 8),
                        LinearProgressIndicator(
                          value: 0.6,
                          backgroundColor: Colors.grey[200],
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.orange),
                        ),
                        SizedBox(height: 4),
                        Text(
                          "Estimated completion: 2-3 business days",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.grey[600],
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
    );
  }

  Widget _timelineTile(String title, String time, String desc) {
    return ListTile(
      leading: const Icon(Icons.history, color: Colors.blue),
      title: Text(title),
      subtitle: Text("$time • $desc"),
    );
  }

  Widget _docTile(String title, String desc, bool verified) {
    return ListTile(
      leading: Icon(
        verified ? Icons.verified : Icons.pending,
        color: verified ? Colors.green : Colors.orange,
      ),
      title: Text(title),
      subtitle: Text(desc),
    );
  }

  Widget _infoTile(IconData icon, String title, String desc) {
    return ListTile(
      leading: Icon(icon, color: Colors.blue),
      title: Text(title),
      subtitle: Text(desc),
    );
  }

  Widget _helpButton(IconData icon, String label) {
    return Column(
      children: [
        CircleAvatar(
          backgroundColor: Colors.blue.shade100,
          child: Icon(icon, color: Colors.blue),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
