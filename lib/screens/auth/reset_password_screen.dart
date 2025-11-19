// import 'package:flutter/material.dart';
// import 'package:hellobajar/core/utils/validators.dart';
// import 'package:hellobajar/providers/auth_provider.dart';
// import 'package:provider/provider.dart';

// class ResetPasswordScreen extends StatefulWidget {
//   const ResetPasswordScreen({super.key});

//   @override
//   State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
// }

// class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _newCtrl = TextEditingController();
//   final _confirmCtrl = TextEditingController();
//   String? _accessFromOtp;

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     final raw = ModalRoute.of(context)?.settings.arguments;
//     if (raw is Map) {
//       final args = Map<String, dynamic>.from(raw);
//       _accessFromOtp = args['access']?.toString();
//     }
//   }

//   @override
//   void dispose() {
//     _newCtrl.dispose();
//     _confirmCtrl.dispose();
//     super.dispose();
//   }

//   Future<void> _submit() async {
//     if (!_formKey.currentState!.validate()) return;
//     final auth = context.read<AuthProvider>();
//     final ok = await auth.resetPassword(
//       newPassword: _newCtrl.text,
//       confirmPassword: _confirmCtrl.text,
//       accessTokenOverride: _accessFromOtp,
//     );
//     if (!mounted) return;
//     if (ok) {
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Password reset successful')));
//       Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(auth.error ?? 'Failed')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Reset Password')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               TextFormField(
//                 controller: _newCtrl,
//                 decoration: const InputDecoration(labelText: 'New Password'),
//                 obscureText: true,
//                 validator: Validators.password,
//               ),
//               const SizedBox(height: 12),
//               TextFormField(
//                 controller: _confirmCtrl,
//                 decoration: const InputDecoration(labelText: 'Confirm Password'),
//                 obscureText: true,
//                 validator: (v) {
//                   final basic = Validators.password(v);
//                   if (basic != null) return basic;
//                   if (v != _newCtrl.text) return 'Passwords do not match';
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),
//               Consumer<AuthProvider>(
//                 builder: (context, auth, _) => SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: auth.loading ? null : _submit,
//                     child: auth.loading
//                         ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
//                         : const Text('Reset Password'),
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
import 'package:hellobajar/widgets/custom_textfield_widget.dart';
import 'package:provider/provider.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _newCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();
  String? _accessFromOtp;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final raw = ModalRoute.of(context)?.settings.arguments;
    if (raw is Map) {
      final args = Map<String, dynamic>.from(raw);
      _accessFromOtp = args['access']?.toString();
    }
  }

  @override
  void dispose() {
    _newCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final ok = await auth.resetPassword(
      newPassword: _newCtrl.text,
      confirmPassword: _confirmCtrl.text,
      accessTokenOverride: _accessFromOtp,
    );
    if (!mounted) return;
    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Password reset successful')));
      Navigator.pushNamedAndRemoveUntil(context, '/login', (_) => false);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(auth.error ?? 'Failed')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;
    final auth = context.watch<AuthProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFFDF6EE),
      appBar: AppBar(backgroundColor: const Color(0xFFFDF6EE)),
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
                      "Reset Password",
                      style: TextStyle(
                        fontSize: w * 0.07,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.04),

                  /// New Password
                  _buildValidatedTextField(
                    label: "New Password",
                    controller: _newCtrl,
                    validator: Validators.password,
                    obscureText: true,
                  ),
                  SizedBox(height: h * 0.02),

                  /// Confirm Password
                  _buildValidatedTextField(
                    label: "Confirm New Password",
                    controller: _confirmCtrl,
                    validator: (v) {
                      final basic = Validators.password(v);
                      if (basic != null) return basic;
                      if (v != _newCtrl.text) return 'Passwords do not match';
                      return null;
                    },
                    obscureText: true,
                  ),
                  SizedBox(height: h * 0.03),

                  /// Update Button
                  SizedBox(
                    width: double.infinity,
                    height: h * 0.065,
                    child: CustomButton(
                      title: auth.loading ? "Loading..." : "Update Password",
                      onPressed: auth.loading ? null : _submit,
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