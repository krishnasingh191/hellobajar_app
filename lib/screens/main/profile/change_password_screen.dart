// import 'package:flutter/material.dart';
// import 'package:hellobajar/core/utils/validators.dart';
// import 'package:hellobajar/providers/userprofile_provider.dart';
// import 'package:provider/provider.dart';

// class ChangePasswordScreen extends StatefulWidget {
//   const ChangePasswordScreen({super.key});

//   @override
//   State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
// }

// class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _currentCtrl = TextEditingController();
//   final _newCtrl = TextEditingController();

//   @override
//   void dispose() {
//     _currentCtrl.dispose();
//     _newCtrl.dispose();
//     super.dispose();
//   }

//   Future<void> _submit() async {
//     if (!_formKey.currentState!.validate()) return;
//     final provider = context.read<UserProfileProvider>();
//     final ok = await provider.changePassword(
//       currentPassword: _currentCtrl.text,
//       newPassword: _newCtrl.text,
//     );
//     if (!mounted) return;
//     if (ok) {
//       Navigator.pop(context);
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Password changed')));
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(provider.error ?? 'Failed')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Change Password')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               TextFormField(
//                 controller: _currentCtrl,
//                 decoration: const InputDecoration(labelText: 'Current Password'),
//                 obscureText: true,
//                 validator: Validators.password,
//               ),
//               const SizedBox(height: 12),
//               TextFormField(
//                 controller: _newCtrl,
//                 decoration: const InputDecoration(labelText: 'New Password'),
//                 obscureText: true,
//                 validator: Validators.password,
//               ),
//               const SizedBox(height: 20),
//               Consumer<UserProfileProvider>(
//                 builder: (context, provider, _) => SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: provider.loading ? null : _submit,
//                     child: provider.loading
//                         ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
//                         : const Text('Update'),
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
import 'package:hellobajar/providers/userprofile_provider.dart';
import 'package:hellobajar/widgets/custom_button_widget.dart';
import 'package:hellobajar/widgets/custom_textfield_widget.dart';
import 'package:provider/provider.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _currentCtrl = TextEditingController();
  final _newCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  @override
  void dispose() {
    _currentCtrl.dispose();
    _newCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final provider = context.read<UserProfileProvider>();
    final ok = await provider.changePassword(
      currentPassword: _currentCtrl.text,
      newPassword: _newCtrl.text,
    );
    if (!mounted) return;
    if (ok) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password changed successfully'),
          backgroundColor: Colors.green,
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.error ?? 'Failed to change password')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    double h = MediaQuery.of(context).size.height;
    double w = MediaQuery.of(context).size.width;
    final provider = context.watch<UserProfileProvider>();

    return Scaffold(
      backgroundColor: const Color(0xFFFDF6EE),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFDF6EE),
        elevation: 0,
        title: const Text(
          'Change Password',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        foregroundColor: Colors.black,
      ),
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
                  /// Header Icon
                  Center(
                    child: Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Icon(
                        Icons.lock_outline,
                        size: 40,
                        color: Colors.blue[600],
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.03),

                  /// Title
                  Center(
                    child: Text(
                      "Change Your Password",
                      style: TextStyle(
                        fontSize: w * 0.07,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.01),

                  /// Subtitle
                  Center(
                    child: Text(
                      "Update your password to keep your account secure",
                      style: TextStyle(
                        fontSize: w * 0.04,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.04),

                  /// Current Password
                  _buildValidatedTextField(
                    label: "Current Password",
                    controller: _currentCtrl,
                    validator: Validators.password,
                    obscureText: true,
                  ),
                  SizedBox(height: h * 0.03),

                  /// New Password
                  _buildValidatedTextField(
                    label: "New Password",
                    controller: _newCtrl,
                    validator: Validators.password,
                    obscureText: true,
                  ),
                  SizedBox(height: h * 0.03),

                  /// Confirm New Password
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
                  SizedBox(height: h * 0.04),

                  /// Update Button
                  SizedBox(
                    width: double.infinity,
                    height: h * 0.065,
                    child: CustomButton(
                      title: provider.loading ? "Updating..." : "Update Password",
                      onPressed: provider.loading ? null : _submit,
                      color: Colors.blue[600] ?? Colors.blue,
                    ),
                  ),

                  SizedBox(height: h * 0.02),

                  /// Info Message
                  Container(
                    padding: EdgeInsets.all(w * 0.04),
                    decoration: BoxDecoration(
                      color: Colors.blue[50],
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: Colors.blue[200] ?? Colors.blue,
                        width: 0.5,
                      ),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.info_outline,
                          color: Colors.blue[600],
                          size: 20,
                        ),
                        SizedBox(width: w * 0.03),
                        Expanded(
                          child: Text(
                            "Use a strong password with mix of letters, numbers and symbols",
                            style: TextStyle(
                              fontSize: w * 0.035,
                              color: Colors.blue[700],
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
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
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}