//ignore_for_file: unused_import,
//ignore: deprecated_member_use,
import 'package:flutter/material.dart';
import 'package:training/Screens/splashscreen.dart';
import 'package:training/Screens/registrationpage.dart';

class RegistrationPortal extends StatefulWidget {
  const RegistrationPortal({super.key});
  @override
  State<RegistrationPortal> createState() => _RegistrationPortalState();
}

class _RegistrationPortalState extends State<RegistrationPortal> {
  final _formKey = GlobalKey<FormState>();
  // ignore: non_constant_identifier_names
  final TextEditingController NameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  // ignore: non_constant_identifier_names
  final TextEditingController PhoneController = TextEditingController();
  // ignore: non_constant_identifier_names
  final TextEditingController PasswordController = TextEditingController();
  // ignore: non_constant_identifier_names
  final TextEditingController ConfirmPasswordController =
      TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  void _register() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Registration Sucessfully')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue, Colors.pink],
            begin: Alignment.topLeft,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Card(
              elevation: 12,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      const Text(
                        'Registration Portal',
                        style: TextStyle(
                          color: Colors.blue,
                          fontSize: 45,
                          fontWeight: FontWeight.bold,
                          decorationColor: Colors.blue,
                        ),
                      ),
                      const SizedBox(height: 20),
                      // Name Field
                      TextFormField(
                        controller: NameController,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(
                            Icons.person,
                            color: Colors.blue,
                            fontWeight: FontWeight.normal,
                          ),
                          labelText: 'Name',
                          labelStyle: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.normal,
                            decorationColor: Colors.black,
                          ),
                        ),
                        validator: (value) =>
                            value!.isEmpty ? 'Enter Your Name' : null,
                      ),
                      const SizedBox(height: 20),
                      // Email Field,
                      TextFormField(
                        controller: emailController,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(
                            Icons.email_outlined,
                            color: Colors.blue,
                            fontWeight: FontWeight.normal,
                          ),
                          labelText: 'email',
                          labelStyle: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.normal,
                            decorationColor: Colors.black,
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty)
                            return 'Enter Your Email';
                          if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                              .hasMatch(value)) {
                            return 'Enter Your Valid Email id';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      // Phone Field,
                      TextFormField(
                        controller: PhoneController,
                        decoration: const InputDecoration(
                          prefixIcon: Icon(
                            Icons.phone_in_talk,
                            color: Colors.blue,
                            fontWeight: FontWeight.normal,
                          ),
                          labelText: 'Phone',
                          labelStyle: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.normal,
                            decorationColor: Colors.black,
                          ),
                        ),
                        validator: (value) => value!.isEmpty
                            ? 'Please Enter Your Phone Number'
                            : null,
                      ),
                      const SizedBox(height: 20),
                      // Password Field,
                      TextFormField(
                        controller: PasswordController,
                        obscureText: _obscurePassword,
                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            Icons.lock_outline,
                            color: Colors.blue,
                            fontWeight: FontWeight.normal,
                          ),
                          labelText: 'Password',
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value!.isEmpty) {
                            return 'Please Enter Your Password';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      // Confirm Password,
                      TextFormField(
                        controller: ConfirmPasswordController,
                        obscureText: _obscureConfirmPassword,
                        decoration: InputDecoration(
                          prefixIcon: Icon(
                            Icons.lock_outline,
                            color: Colors.blue,
                            fontWeight: FontWeight.normal,
                          ),
                          labelText: 'ConfirmPassword',
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureConfirmPassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () {
                              setState(() {
                                _obscureConfirmPassword =
                                    !_obscureConfirmPassword;
                              });
                            },
                          ),
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please Enter Your Confirm Password';
                          }
                          if (value != PasswordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 20),
                      //Registration Button,
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            backgroundColor: Colors.blue,
                          ),
                          onPressed: _register,
                          child: const Text(
                            'Register',
                            style: TextStyle(fontSize: 18, color: Colors.black),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
