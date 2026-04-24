import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class LoginSecurityScreen extends StatefulWidget {
  const LoginSecurityScreen({super.key});

  @override
  State<LoginSecurityScreen> createState() => _LoginSecurityScreenState();
}

class _LoginSecurityScreenState extends State<LoginSecurityScreen> {
  void _showEditDialog(String title, String currentValue, String hint, {Function(String)? onSave}) {
    final controller = TextEditingController(text: currentValue);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text('Edit $title', style: const TextStyle(fontSize: 18)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Current $title: $currentValue', style: TextStyle(fontSize: 13, color: Colors.grey.shade700)),
            const SizedBox(height: 16),
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: hint,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: const BorderSide(color: Color(0xFF007185), width: 1.5),
                ),
              ),
              obscureText: title == 'Password',
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFF0C14B),
              elevation: 0,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              if (onSave != null) {
                onSave(controller.text);
              }
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$title updated successfully!'),
                  behavior: SnackBarBehavior.floating,
                  duration: const Duration(seconds: 2),
                ),
              );
            },
            child: const Text('Save Changes', style: TextStyle(color: Colors.black87)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAEDED),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(56),
        child: AppBar(
          flexibleSpace: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF84D8E3), Color(0xFFA6E6CE)],
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
              ),
            ),
          ),
          title: const Text('Login & Security', style: TextStyle(color: Colors.black87, fontWeight: FontWeight.w500)),
        ),
      ),
      body: Consumer<AuthProvider>(
        builder: (context, auth, _) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  color: Colors.white,
                  width: double.infinity,
                  child: const Text(
                    'Login & Security',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(height: 2),
                _buildSecurityItem(
                  title: 'Name',
                  value: auth.userName.isNotEmpty ? auth.userName : 'test user',
                  onEdit: () => _showEditDialog(
                    'Name', 
                    auth.userName.isNotEmpty ? auth.userName : 'test user', 
                    'Enter new name',
                    onSave: (val) {
                      final provider = Provider.of<AuthProvider>(context, listen: false);
                      provider.updateUserName(val);
                    },
                  ),
                ),
                _buildSecurityItem(
                  title: 'Email',
                  value: 'test@shopeasy.com',
                  onEdit: () => _showEditDialog('Email', 'test@shopeasy.com', 'Enter new email address'),
                ),
                _buildSecurityItem(
                  title: 'Primary mobile number',
                  value: '+91 9876543210',
                  onEdit: () => _showEditDialog('Mobile Number', '+91 9876543210', 'Enter new mobile number'),
                  helpText: 'Quickly sign in, easily recover passwords, and receive security notifications with this mobile number.',
                ),
                _buildSecurityItem(
                  title: 'Password',
                  value: '********',
                  onEdit: () => _showEditDialog('Password', '', 'Enter new password'),
                ),
                const SizedBox(height: 10),
                
                // Advanced Secuirty section
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.only(left: 16, top: 20, bottom: 10),
                  width: double.infinity,
                  child: const Text('Advanced Security Settings', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
                const SizedBox(height: 1),
                _buildSecurityItem(
                  title: '2-Step Verification',
                  value: 'Turn on 2-Step Verification for extra security.',
                  onEdit: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('2-Step Verification setup coming soon'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  editLabel: 'Turn on',
                  isButtonSecondary: true,
                ),
                _buildSecurityItem(
                  title: 'Compromised account?',
                  value: 'Take steps like changing your password and signing out everywhere.',
                  onEdit: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Securing account...'),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                  editLabel: 'Start',
                  isButtonSecondary: true,
                ),
                const SizedBox(height: 30),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildSecurityItem({
    required String title,
    required String value,
    required VoidCallback onEdit,
    String? helpText,
    String editLabel = 'Edit',
    bool isButtonSecondary = false,
  }) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(bottom: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(fontSize: 14)),
                if (helpText != null) ...[
                  const SizedBox(height: 8),
                  Text(helpText, style: TextStyle(fontSize: 13, color: Colors.grey.shade600, height: 1.3)),
                ],
              ],
            ),
          ),
          const SizedBox(width: 16),
          SizedBox(
            height: 36,
            child: OutlinedButton(
              onPressed: onEdit,
              style: OutlinedButton.styleFrom(
                backgroundColor: isButtonSecondary ? Colors.white : Colors.grey.shade50,
                side: BorderSide(color: Colors.grey.shade400),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              child: Text(editLabel, style: const TextStyle(color: Colors.black87, fontSize: 13)),
            ),
          ),
        ],
      ),
    );
  }
}
