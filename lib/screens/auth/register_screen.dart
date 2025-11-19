// import 'package:flutter/material.dart';
// import 'package:hellobajar/core/utils/validators.dart';
// import 'package:hellobajar/providers/auth_provider.dart';
// import 'package:provider/provider.dart';

// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({super.key});

//   @override
//   State<RegisterScreen> createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _firstCtrl = TextEditingController();
//   final _lastCtrl = TextEditingController();
//   final _emailCtrl = TextEditingController();
//   final _passwordCtrl = TextEditingController();

//   @override
//   void dispose() {
//     _firstCtrl.dispose();
//     _lastCtrl.dispose();
//     _emailCtrl.dispose();
//     _passwordCtrl.dispose();
//     super.dispose();
//   }

//   Future<void> _submit() async {
//     if (!_formKey.currentState!.validate()) return;
//     final auth = context.read<AuthProvider>();
//     final ok = await auth.register(
//       firstName: _firstCtrl.text.trim(),
//       lastName: _lastCtrl.text.trim(),
//       email: _emailCtrl.text.trim(),
//       password: _passwordCtrl.text,
//     );
//     if (!mounted) return;
//     if (ok) {
//       Navigator.pushNamed(context, '/verify-otp', arguments: _emailCtrl.text.trim());
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(auth.error ?? 'Registration failed')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Register')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: ListView(
//             children: [
//               TextFormField(
//                 controller: _firstCtrl,
//                 decoration: const InputDecoration(labelText: 'First Name'),
//                 validator: (v) => Validators.required(v, 'First name'),
//               ),
//               const SizedBox(height: 12),
//               TextFormField(
//                 controller: _lastCtrl,
//                 decoration: const InputDecoration(labelText: 'Last Name'),
//                 validator: (v) => Validators.required(v, 'Last name'),
//               ),
//               const SizedBox(height: 12),
//               TextFormField(
//                 controller: _emailCtrl,
//                 decoration: const InputDecoration(labelText: 'Email'),
//                 validator: Validators.email,
//               ),
//               const SizedBox(height: 12),
//               TextFormField(
//                 controller: _passwordCtrl,
//                 decoration: const InputDecoration(labelText: 'Password'),
//                 obscureText: true,
//                 validator: Validators.password,
//               ),
//               const SizedBox(height: 20),
//               Consumer<AuthProvider>(
//                 builder: (context, auth, _) => SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: auth.loading ? null : _submit,
//                     child: auth.loading
//                         ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
//                         : const Text('Register'),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:hellobajar/core/utils/validators.dart';
import 'package:hellobajar/providers/auth_provider.dart';
import 'package:hellobajar/widgets/custom_button_widget.dart';
import 'package:hellobajar/widgets/custom_text_button_widget.dart';
import 'package:hellobajar/widgets/custom_textfield_widget.dart';
import 'package:provider/provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstCtrl = TextEditingController();
  final _lastCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  @override
  void dispose() {
    _firstCtrl.dispose();
    _lastCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final ok = await auth.register(
      firstName: _firstCtrl.text.trim(),
      lastName: _lastCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      password: _passwordCtrl.text,
    );
    if (!mounted) return;
    if (ok) {
      Navigator.pushNamed(context, '/verify-otp', arguments: _emailCtrl.text.trim());
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(auth.error ?? 'Registration failed')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      appBar: AppBar(backgroundColor: const Color(0xFFFDF6EE)),
      backgroundColor: const Color(0xFFFDF6EE),
      body: Center(
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: w * 0.08,
            vertical: h * 0.04,
          ),
          width: w * 0.9,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                blurRadius: 10,
                spreadRadius: 2,
                color: Colors.black12,
              ),
            ],
          ),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      "Create Account",
                      style: TextStyle(
                        fontSize: w * 0.07,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.01),
                  Center(
                    child: Text(
                      "Sign up to start shopping",
                      style: TextStyle(
                        fontSize: w * 0.04,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.04),

                  /// First Name
                  _buildValidatedTextField(
                    label: "First Name",
                    controller: _firstCtrl,
                    validator: (v) => Validators.required(v, 'First name'),
                  ),
                  SizedBox(height: h * 0.03),

                  /// Last Name
                  _buildValidatedTextField(
                    label: "Last Name",
                    controller: _lastCtrl,
                    validator: (v) => Validators.required(v, 'Last name'),
                  ),
                  SizedBox(height: h * 0.03),

                  /// Email
                  _buildValidatedTextField(
                    label: "Email",
                    controller: _emailCtrl,
                    validator: Validators.email,
                  ),
                  SizedBox(height: h * 0.03),

                  /// Password
                  _buildValidatedTextField(
                    label: "Password",
                    controller: _passwordCtrl,
                    validator: Validators.password,
                    obscureText: true,
                  ),
                  SizedBox(height: h * 0.03),

                  /// Confirm Password
                  _buildValidatedTextField(
                    label: "Confirm Password",
                    controller: _confirmCtrl,
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'Confirm password is required';
                      if (v != _passwordCtrl.text) return 'Passwords do not match';
                      return null;
                    },
                    obscureText: true,
                  ),
                  SizedBox(height: h * 0.03),

                  /// Register Button
                  SizedBox(
                    width: double.infinity,
                    height: h * 0.065,
                    child: CustomButton(
                      title: auth.loading ? "Loading..." : "Sign Up",
                      onPressed: auth.loading ? null : _submit,
                    ),
                  ),

                  SizedBox(height: h * 0.03),

                  /// OR Divider
                  Row(
                    children: [
                      Expanded(child: Divider(color: Colors.grey[400])),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.0),
                        child: Text("OR"),
                      ),
                      Expanded(child: Divider(color: Colors.grey[400])),
                    ],
                  ),

                  SizedBox(height: h * 0.015),

                  /// Sign In Text
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Already have an account? ",
                        style: TextStyle(
                          color: Colors.grey[700],
                          fontSize: w * 0.04,
                        ),
                        children: [
                          WidgetSpan(
                            child: CustomTextButton(
                              title: "Sign In",
                              onTap: () {
                                Navigator.pushNamed(context, '/login');
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildValidatedTextField({
    required String label,
    required TextEditingController controller,
    required String? Function(String?) validator,
    bool obscureText = false,
  }) {
    return FormField<String>(
      validator: (value) => validator(controller.text),
      builder: (FormFieldState<String> field) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomTextField(
              label: label,
              controller: controller,
              obscureText: obscureText,
            ),
            if (field.hasError)
              Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  field.errorText ?? '',
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ),
          ],
        );
      },
    );
  }
}