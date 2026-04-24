import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

enum AuthMode { login, register }

class _AuthScreenState extends State<AuthScreen> {
  AuthMode _authMode = AuthMode.login;
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _nameController = TextEditingController();
  bool _obscurePassword = true;

  void _submit() {
    FocusScope.of(context).unfocus();
    final auth = Provider.of<AuthProvider>(context, listen: false);

    if (_emailController.text.trim().isEmpty || _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill all fields'), behavior: SnackBarBehavior.floating),
      );
      return;
    }

    String? error;
    if (_authMode == AuthMode.login) {
      error = auth.login(_emailController.text, _passwordController.text);
    } else {
      if (_nameController.text.trim().isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Please enter your name'), behavior: SnackBarBehavior.floating),
        );
        return;
      }
      error = auth.register(_emailController.text, _passwordController.text, _nameController.text);
    }

    if (error != null) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(error),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.red.shade700,
          duration: const Duration(seconds: 3),
        ),
      );
    } else if (_authMode == AuthMode.register) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Account created successfully! Please sign in.'),
          behavior: SnackBarBehavior.floating,
          backgroundColor: Colors.green.shade700,
          duration: const Duration(seconds: 3),
        ),
      );
      setState(() {
        _authMode = AuthMode.login;
        _passwordController.clear();
        _nameController.clear();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Top gradient bar
              Container(
                height: 60,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF84D8E3), Color(0xFFA6E6CE)],
                    begin: Alignment.centerLeft,
                    end: Alignment.centerRight,
                  ),
                ),
                child: const Center(
                  child: Text(
                    'ShopEasy',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      fontStyle: FontStyle.italic,
                      color: Color(0xFF232F3E),
                      letterSpacing: -0.5,
                    ),
                  ),
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Sign In / Create Account header
                    Text(
                      _authMode == AuthMode.login ? 'Sign in' : 'Create account',
                      style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),

                    // Test account hint
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFF8E1),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: const Color(0xFFFFE082)),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.info_outline, color: Color(0xFFF57C00), size: 18),
                          SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              'Test account: test@shopeasy.com / 123456',
                              style: TextStyle(fontSize: 12, color: Color(0xFF6D4C00)),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Name field (register only)
                    if (_authMode == AuthMode.register) ...[
                      _buildLabel('Your name'),
                      const SizedBox(height: 4),
                      TextField(
                        controller: _nameController,
                        decoration: const InputDecoration(
                          hintText: 'First and last name',
                          hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                      ),
                      const SizedBox(height: 14),
                    ],

                    // Email field
                    _buildLabel(_authMode == AuthMode.login ? 'Email or mobile phone number' : 'Mobile number or email'),
                    const SizedBox(height: 4),
                    TextField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        hintText: 'Enter your email',
                        hintStyle: TextStyle(color: Colors.grey, fontSize: 14),
                      ),
                    ),
                    const SizedBox(height: 14),

                    // Password field
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _buildLabel(_authMode == AuthMode.login ? 'Password' : 'Create a password'),
                        if (_authMode == AuthMode.login)
                          GestureDetector(
                            onTap: _showForgotPasswordDialog,
                            child: const Text(
                              'Forgot password?',
                              style: TextStyle(color: Color(0xFF007185), fontSize: 13),
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    TextField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      decoration: InputDecoration(
                        hintText: _authMode == AuthMode.login ? 'Enter your password' : 'At least 6 characters',
                        hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                        suffixIcon: IconButton(
                          icon: Icon(
                            _obscurePassword ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                            color: Colors.grey.shade600,
                            size: 22,
                          ),
                          onPressed: () => setState(() => _obscurePassword = !_obscurePassword),
                        ),
                      ),
                    ),
                    if (_authMode == AuthMode.register) ...[
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Icon(Icons.info_outline, size: 14, color: Colors.grey.shade600),
                          const SizedBox(width: 4),
                          Text(
                            'Passwords must be at least 6 characters.',
                            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 20),

                    // Submit Button
                    SizedBox(
                      width: double.infinity,
                      height: 46,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFF0C14B),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                            side: const BorderSide(color: Color(0xFFA88734)),
                          ),
                          elevation: 0,
                        ),
                        onPressed: _submit,
                        child: Text(
                          _authMode == AuthMode.login ? 'Sign in' : 'Create your ShopEasy account',
                          style: const TextStyle(color: Colors.black87, fontSize: 14),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Legal text
                    Text(
                      'By continuing, you agree to ShopEasy\'s Conditions of Use and Privacy Notice.',
                      style: TextStyle(fontSize: 12, color: Colors.grey.shade700, height: 1.4),
                    ),
                    const SizedBox(height: 24),

                    // Divider with text
                    Row(
                      children: [
                        Expanded(child: Divider(color: Colors.grey.shade300)),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 14),
                          child: Text(
                            _authMode == AuthMode.login ? 'New to ShopEasy?' : 'Already have an account?',
                            style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                          ),
                        ),
                        Expanded(child: Divider(color: Colors.grey.shade300)),
                      ],
                    ),
                    const SizedBox(height: 14),

                    // Toggle auth mode button
                    SizedBox(
                      width: double.infinity,
                      height: 42,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
                          side: BorderSide(color: Colors.grey.shade400),
                          backgroundColor: const Color(0xFFF5F5F5),
                        ),
                        onPressed: () {
                          setState(() {
                            _authMode = _authMode == AuthMode.login ? AuthMode.register : AuthMode.login;
                          });
                        },
                        child: Text(
                          _authMode == AuthMode.login
                              ? 'Create your ShopEasy account'
                              : 'Sign in to your account',
                          style: const TextStyle(color: Colors.black87, fontSize: 13),
                        ),
                      ),
                    ),
                    const SizedBox(height: 30),

                    // Footer
                    Center(
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              _footerLink('Conditions of Use'),
                              const SizedBox(width: 16),
                              _footerLink('Privacy Notice'),
                              const SizedBox(width: 16),
                              _footerLink('Help'),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            '© 2024 ShopEasy. All rights reserved.',
                            style: TextStyle(fontSize: 11, color: Colors.grey.shade500),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold),
    );
  }

  Widget _footerLink(String text) {
    return GestureDetector(
      onTap: () {
        showDialog(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(text),
            content: Text('$text page for ShopEasy. This is a demo app.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(),
                child: const Text('OK', style: TextStyle(color: Color(0xFF007185))),
              ),
            ],
          ),
        );
      },
      child: Text(
        text,
        style: const TextStyle(color: Color(0xFF007185), fontSize: 12),
      ),
    );
  }

  void _showForgotPasswordDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        title: const Text('Password assistance', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Enter the email address associated with your ShopEasy account.',
              style: TextStyle(fontSize: 13, height: 1.4),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 10, vertical: 12),
              ),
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
            ),
            onPressed: () {
              Navigator.of(ctx).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Password reset link sent to your email!'),
                  behavior: SnackBarBehavior.floating,
                ),
              );
            },
            child: const Text('Continue', style: TextStyle(color: Colors.black87)),
          ),
        ],
      ),
    );
  }
}
