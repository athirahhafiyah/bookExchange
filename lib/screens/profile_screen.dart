import 'package:flutter/material.dart';
import 'package:book_exchange/screens/about_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String _nickname = 'Nurin Arissa';
  String _matricNo = '2314321';
  String _phoneNo = '011-4210778';

  final _nicknameCtrl = TextEditingController();
  final _matricNoCtrl = TextEditingController();
  final _phoneNoCtrl = TextEditingController();
  bool _editing = false;

  final int _listedCount = 5;
  final int _soldCount = 4;

  @override
  void initState() {
    super.initState();
    _nicknameCtrl.text = _nickname;
    _matricNoCtrl.text = _matricNo;
    _phoneNoCtrl.text = _phoneNo;
  }

  @override
  void dispose() {
    _nicknameCtrl.dispose();
    _matricNoCtrl.dispose();
    _phoneNoCtrl.dispose();
    super.dispose();
  }

  Future<void> _showEditDialog() async {
    // Load current values into the text fields before opening
    _nicknameCtrl.text = _nickname;
    _matricNoCtrl.text = _matricNo;
    _phoneNoCtrl.text = _phoneNo;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Edit Profile'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: _nicknameCtrl,
                decoration: const InputDecoration(labelText: 'Nickname'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _matricNoCtrl,
                decoration: const InputDecoration(labelText: 'Matric No.'),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _phoneNoCtrl,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Phone No.'),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFCB7087),
            ),
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() {
        if (_nicknameCtrl.text.trim().isNotEmpty) {
          _nickname = _nicknameCtrl.text.trim();
        }
        if (_matricNoCtrl.text.trim().isNotEmpty) {
          _matricNo = _matricNoCtrl.text.trim();
        }
        if (_phoneNoCtrl.text.trim().isNotEmpty) {
          _phoneNo = _phoneNoCtrl.text.trim();
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        centerTitle: true,
        backgroundColor: const Color(0xFFCB7087),
        foregroundColor: Colors.white,
        elevation: 2,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Profile icon
                const CircleAvatar(
                  radius: 37,
                  backgroundColor: Color(0xFFCB7087),
                  child: CircleAvatar(
                    radius: 34,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.person, size: 37, color: Colors.black),
                  ),
                ),

                const SizedBox(width: 16),

                // Profile header
                Expanded(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _nickname,
                        style: Theme.of(context).textTheme.titleLarge
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        _matricNo,
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: Colors.grey[700],
                          fontWeight: FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),

            Row(
              children: [
                _buildStatCard(
                  label: 'Listed Books',
                  count: _listedCount.toString(),
                  icon: Icons.library_books,
                ),
                const SizedBox(width: 12),
                _buildStatCard(
                  label: 'Sold Books',
                  count: _soldCount.toString(),
                  icon: Icons.check_circle,
                ),
              ],
            ),

            const SizedBox(height: 16),
            const Divider(),
            const SizedBox(height: 8),

            Card(
              child: ListTile(
                leading: Icon(Icons.settings),
                title: Text('Accounts Settings'),
                trailing: Icon(Icons.chevron_right),
                onTap: _showEditDialog,
              ),
            ),

            const SizedBox(height: 8),

            Card(
              child: ListTile(
                leading: Icon(Icons.info),
                title: Text('About App'),
                trailing: Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AboutScreen()),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCard({
    required String label,
    required String count,
    required IconData icon,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.pink, size: 24),
            const SizedBox(height: 8),
            Text(
              count,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey[600],
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
