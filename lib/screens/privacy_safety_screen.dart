import 'package:flutter/material.dart';

class PrivacySafetyScreen extends StatefulWidget {
  const PrivacySafetyScreen({super.key});

  @override
  State<PrivacySafetyScreen> createState() => _PrivacySafetyScreenState();
}

class _PrivacySafetyScreenState extends State<PrivacySafetyScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final List<MeetingRequest> _pendingRequests = [
    MeetingRequest(
      id: '1',
      userName: 'Sarah Wilson',
      location: 'Central Park Cafe',
      dateTime: DateTime.now().add(const Duration(days: 1)),
      message: 'Would love to discuss the latest tech trends!',
    ),
    MeetingRequest(
      id: '2',
      userName: 'Mike Brown',
      location: 'Downtown Library',
      dateTime: DateTime.now().add(const Duration(days: 2)),
      message: 'Interested in networking opportunities',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy & Safety'),
        backgroundColor: Colors.blue.shade900,
      ),
      body: Column(
        children: [
          Container(
            color: Colors.blue.shade900,
            child: TabBar(
              controller: _tabController,
              tabs: const [
                Tab(text: 'Meeting Requests'),
                Tab(text: 'Report User'),
                Tab(text: 'Safety Tips'),
              ],
              indicatorColor: Colors.white,
              labelColor: Colors.white,
              unselectedLabelColor: Colors.white70,
            ),
          ),
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildMeetingRequests(),
                _buildReportUser(),
                _buildSafetyTips(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMeetingRequests() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _pendingRequests.length,
      itemBuilder: (context, index) {
        final request = _pendingRequests[index];
        return Card(
          margin: const EdgeInsets.only(bottom: 16),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      backgroundColor: Colors.blue.shade100,
                      child: Text(
                        request.userName[0],
                        style: TextStyle(
                          color: Colors.blue.shade900,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            request.userName,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            request.location,
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      _formatDateTime(request.dateTime),
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(request.message),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    TextButton(
                      onPressed: () => _showDeclineDialog(request),
                      child: const Text('Decline'),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: () => _showAcceptDialog(request),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue.shade900,
                      ),
                      child: const Text('Accept'),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildReportUser() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Report a User',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            decoration: const InputDecoration(
              labelText: 'Username',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 16),
          DropdownButtonFormField<String>(
            decoration: const InputDecoration(
              labelText: 'Reason for Report',
              border: OutlineInputBorder(),
            ),
            items: const [
              DropdownMenuItem(
                value: 'inappropriate_behavior',
                child: Text('Inappropriate Behavior'),
              ),
              DropdownMenuItem(
                value: 'harassment',
                child: Text('Harassment'),
              ),
              DropdownMenuItem(
                value: 'spam',
                child: Text('Spam'),
              ),
              DropdownMenuItem(
                value: 'fake_profile',
                child: Text('Fake Profile'),
              ),
              DropdownMenuItem(
                value: 'other',
                child: Text('Other'),
              ),
            ],
            onChanged: (value) {
              // TODO: Handle reason selection
            },
          ),
          const SizedBox(height: 16),
          TextField(
            maxLines: 4,
            decoration: const InputDecoration(
              labelText: 'Additional Details',
              border: OutlineInputBorder(),
              hintText: 'Please provide more information about the incident...',
            ),
          ),
          const SizedBox(height: 24),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => _showReportConfirmation(),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade900,
                padding: const EdgeInsets.symmetric(vertical: 16),
              ),
              child: const Text('Submit Report'),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSafetyTips() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildSafetyTipCard(
            icon: Icons.verified_user,
            title: 'Verified Spots',
            description: 'Look for the verified badge on meeting spots. These locations have been checked for safety and reliability.',
          ),
          const SizedBox(height: 16),
          _buildSafetyTipCard(
            icon: Icons.people,
            title: 'Public Meetings',
            description: 'Always meet in public places during daylight hours. Avoid secluded or private locations.',
          ),
          const SizedBox(height: 16),
          _buildSafetyTipCard(
            icon: Icons.notifications,
            title: 'Share Your Location',
            description: 'Share your meeting location with a trusted friend or family member.',
          ),
          const SizedBox(height: 16),
          _buildSafetyTipCard(
            icon: Icons.report_problem,
            title: 'Trust Your Instincts',
            description: 'If something feels wrong, leave immediately. Your safety is our top priority.',
          ),
          const SizedBox(height: 16),
          _buildSafetyTipCard(
            icon: Icons.security,
            title: 'Anonymous Reporting',
            description: 'You can report any concerns anonymously. We take all reports seriously.',
          ),
        ],
      ),
    );
  }

  Widget _buildSafetyTipCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.blue.shade900),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(description),
          ],
        ),
      ),
    );
  }

  void _showAcceptDialog(MeetingRequest request) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Accept Meeting Request'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Location: ${request.location}'),
            Text('Date: ${_formatDateTime(request.dateTime)}'),
            const SizedBox(height: 16),
            const Text(
              'Remember to:\n'
              '• Meet in a public place\n'
              '• Share your location with friends\n'
              '• Trust your instincts\n'
              '• Report any concerns',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Handle acceptance
              Navigator.pop(context);
              _showSuccessSnackBar('Meeting request accepted');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade900,
            ),
            child: const Text('Confirm'),
          ),
        ],
      ),
    );
  }

  void _showDeclineDialog(MeetingRequest request) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Decline Meeting Request'),
        content: const Text(
          'Are you sure you want to decline this meeting request? '
          'The user will be notified anonymously.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Handle decline
              Navigator.pop(context);
              _showSuccessSnackBar('Meeting request declined');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            child: const Text('Decline'),
          ),
        ],
      ),
    );
  }

  void _showReportConfirmation() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Submit Report'),
        content: const Text(
          'Your report will be reviewed by our safety team. '
          'We take all reports seriously and will take appropriate action.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Handle report submission
              Navigator.pop(context);
              _showSuccessSnackBar('Report submitted successfully');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue.shade900,
            ),
            child: const Text('Submit'),
          ),
        ],
      ),
    );
  }

  void _showSuccessSnackBar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    return '${dateTime.day}/${dateTime.month}/${dateTime.year} at ${dateTime.hour}:${dateTime.minute.toString().padLeft(2, '0')}';
  }
}

class MeetingRequest {
  final String id;
  final String userName;
  final String location;
  final DateTime dateTime;
  final String message;

  MeetingRequest({
    required this.id,
    required this.userName,
    required this.location,
    required this.dateTime,
    required this.message,
  });
} 