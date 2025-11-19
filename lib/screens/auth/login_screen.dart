// import 'package:flutter/material.dart';
// import 'package:hellobajar/core/utils/validators.dart';
// import 'package:hellobajar/providers/auth_provider.dart';
// import 'package:provider/provider.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _emailCtrl = TextEditingController();
//   final _passwordCtrl = TextEditingController();

//   @override
//   void dispose() {
//     _emailCtrl.dispose();
//     _passwordCtrl.dispose();
//     super.dispose();
//   }

//   Future<void> _submit() async {
//     if (!_formKey.currentState!.validate()) return;
//     final auth = context.read<AuthProvider>();
//     final ok = await auth.login(_emailCtrl.text.trim(), _passwordCtrl.text);
//     if (!mounted) return;
//     if (ok) {
//         Navigator.of(context).pushNamedAndRemoveUntil(
//         '/mainshellscreen',
//         (route) => false,
//       );
//     } else {
//       final msg = auth.error ?? 'Login failed';
//       ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final auth = context.watch<AuthProvider>();
//     return Scaffold(
//       appBar: AppBar(title: const Text('Login')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               TextFormField(
//                 controller: _emailCtrl,
//                 decoration: const InputDecoration(labelText: 'Email'),
//                 validator: Validators.email,
//                 keyboardType: TextInputType.emailAddress,
//               ),
//               const SizedBox(height: 12),
//               TextFormField(
//                 controller: _passwordCtrl,
//                 decoration: const InputDecoration(labelText: 'Password'),
//                 obscureText: true,
//                 validator: Validators.password,
//               ),
//               const SizedBox(height: 20),
//               SizedBox(
//                 width: double.infinity,
//                 child: ElevatedButton(
//                   onPressed: auth.loading ? null : _submit,
//                   child: auth.loading
//                       ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
//                       : const Text('Login'),
//                 ),
//               ),
//               const SizedBox(height: 12),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   TextButton(
//                     onPressed: () => Navigator.pushNamed(context, '/register'),
//                     child: const Text("Don't have account? Register"),
//                   ),
//                 ],
//               ),
//               TextButton(
//                 onPressed: () => Navigator.pushNamed(context, '/forgot-password'),
//                 child: const Text('Forgot Password?'),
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

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final ok = await auth.login(_emailCtrl.text.trim(), _passwordCtrl.text);
    if (!mounted) return;
    if (ok) {
      Navigator.of(context).pushNamedAndRemoveUntil(
        '/mainshellscreen',
        (route) => false,
      );
    } else {
      final msg = auth.error ?? 'Login failed';
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;
    final auth = context.watch<AuthProvider>();

    return Scaffold(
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
                      "Welcome Back",
                      style: TextStyle(
                        fontSize: w * 0.07,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.01),
                  Center(
                    child: Text(
                      "Sign in to your account",
                      style: TextStyle(
                        fontSize: w * 0.04,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.04),

                  /// Email Field
                  _buildValidatedTextField(
                    label: "Email",
                    controller: _emailCtrl,
                    validator: Validators.email,
                  ),
                  SizedBox(height: h * 0.03),

                  /// Password Field
                  _buildValidatedTextField(
                    label: "Password",
                    controller: _passwordCtrl,
                    validator: Validators.password,
                    obscureText: true,
                  ),
                  SizedBox(height: h * 0.02),

                  /// Remember me + forgot password
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Checkbox(
                            value: false,
                            onChanged: (value) {},
                          ),
                          Text(
                            "Remember me",
                            style: TextStyle(fontSize: w * 0.038),
                          ),
                        ],
                      ),
                      CustomTextButton(
                        title: "Forget Password?",
                        onTap: () {
                          Navigator.pushNamed(context, '/forgot-password');
                        },
                      )
                    ],
                  ),
                  SizedBox(height: h * 0.03),

                  /// Sign In Button
                  SizedBox(
                    width: double.infinity,
                    height: h * 0.065,
                    child: CustomButton(
                      title: auth.loading ? "Loading..." : "Sign In",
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

                  /// Sign Up Text
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Don't have an account? ",
                        style: TextStyle(
                          color: Colors.grey[700],
                          fontSize: w * 0.04,
                        ),
                        children: [
                          WidgetSpan(
                            child: CustomTextButton(
                              title: "Signup",
                              onTap: () {
                                Navigator.pushNamed(context, '/register');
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
