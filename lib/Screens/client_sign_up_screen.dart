import 'package:flutter/material.dart';

class ClientSignUpScreen extends StatefulWidget {
  @override
  _ClientSignUpScreenState createState() => _ClientSignUpScreenState();
}

class _ClientSignUpScreenState extends State<ClientSignUpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _otpController = TextEditingController();

  String name = '';
  String email = '';
  String password = '';
  String confirmPassword = '';
  String age = '';
  String country = '';
  String phone = '';
  bool otpSent = false; // Track if OTP has been sent

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF17375E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF17375E),
        elevation: 0,
        title: const Text(
          "Client Sign-Up",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              const Text(
                "Create your account",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Sign up to start connecting with lawyers easily",
                style: TextStyle(color: Colors.white70, fontSize: 16),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              // Name
              _buildTextField(
                label: 'Full Name',
                icon: Icons.person,
                onChanged: (value) => name = value,
                validator: (value) =>
                value!.isEmpty ? 'Please enter your name' : null,
              ),
              const SizedBox(height: 15),

              // Email
              _buildTextField(
                label: 'Email',
                icon: Icons.email,
                onChanged: (value) => email = value,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value!.isEmpty) return 'Please enter your email';
                  if (!value.contains('@')) return 'Enter a valid email';
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // Phone Number
              _buildTextField(
                label: 'Phone Number',
                icon: Icons.phone,
                onChanged: (value) => phone = value,
                keyboardType: TextInputType.phone,
                validator: (value) =>
                value!.isEmpty ? 'Please enter your phone number' : null,
              ),
              const SizedBox(height: 10),

              // OTP Section
              if (otpSent)
                TextFormField(
                  controller: _otpController,
                  keyboardType: TextInputType.number,
                  decoration: InputDecoration(
                    labelText: 'Enter OTP',
                    prefixIcon: const Icon(Icons.confirmation_number),
                    filled: true,
                    fillColor: const Color(0xFF2B4D7E),
                    labelStyle: const TextStyle(color: Colors.white70),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  style: const TextStyle(color: Colors.white),
                ),
              if (otpSent) const SizedBox(height: 15),

              // Send OTP / Verify OTP Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    if (!otpSent) {
                      // TODO: Implement sending OTP via Firebase or backend
                      setState(() {
                        otpSent = true;
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('OTP Sent')),
                      );
                    } else {
                      // TODO: Verify OTP
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('OTP Verified')),
                      );
                    }
                  },
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF00C6FF), Color(0xFF0072FF)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        otpSent ? 'Verify OTP' : 'Send OTP',
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // Password
              _buildTextField(
                label: 'Password',
                icon: Icons.lock,
                obscureText: true,
                onChanged: (value) => password = value,
                validator: (value) {
                  if (value!.isEmpty) return 'Please enter your password';
                  if (value.length < 6)
                    return 'Password must be at least 6 characters';
                  return null;
                },
              ),
              const SizedBox(height: 15),

              // Confirm Password
              _buildTextField(
                label: 'Confirm Password',
                icon: Icons.lock_outline,
                obscureText: true,
                onChanged: (value) => confirmPassword = value,
                validator: (value) =>
                value != password ? 'Passwords do not match' : null,
              ),
              const SizedBox(height: 15),

              // Age
              _buildTextField(
                label: 'Age',
                icon: Icons.cake,
                keyboardType: TextInputType.number,
                onChanged: (value) => age = value,
                validator: (value) =>
                value!.isEmpty ? 'Please enter your age' : null,
              ),
              const SizedBox(height: 15),

              // Country
              _buildTextField(
                label: 'Country',
                icon: Icons.flag,
                onChanged: (value) => country = value,
                validator: (value) =>
                value!.isEmpty ? 'Please enter your country' : null,
              ),
              const SizedBox(height: 30),

              // Sign-Up Button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate() && otpSent) {
                      // TODO: Complete signup after OTP verification
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Sign-Up Complete')),
                      );
                    } else if (!otpSent) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Please verify OTP')),
                      );
                    }
                  },
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF00C6FF), Color(0xFF0072FF)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Text(
                        "Sign Up",
                        style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // Already have account
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Already have an account? ",
                    style: TextStyle(color: Colors.white70),
                  ),
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Login",
                      style: TextStyle(
                          color: Color(0xFF00C6FF),
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required IconData icon,
    required Function(String) onChanged,
    String? Function(String?)? validator,
    bool obscureText = false,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      style: const TextStyle(color: Colors.white),
      obscureText: obscureText,
      keyboardType: keyboardType,
      onChanged: onChanged,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: const Color(0xFF2B4D7E),
        prefixIcon: Icon(icon, color: Colors.white70),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
