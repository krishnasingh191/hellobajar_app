// import 'package:flutter/material.dart';
// import 'package:hellobajar/core/utils/validators.dart';
// import 'package:hellobajar/providers/auth_provider.dart';
// import 'package:provider/provider.dart';

// class ForgotPasswordScreen extends StatefulWidget {
//   const ForgotPasswordScreen({super.key});

//   @override
//   State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
// }

// class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _emailCtrl = TextEditingController();
//   final _otpCtrl = TextEditingController();
//   bool _stepOtp = false;

//   @override
//   void dispose() {
//     _emailCtrl.dispose();
//     _otpCtrl.dispose();
//     super.dispose();
//   }

//   Future<void> _sendEmail() async {
//     if (!_formKey.currentState!.validate()) return;
//     final auth = context.read<AuthProvider>();
//     final ok = await auth.forgotPassword(email: _emailCtrl.text.trim());
//     if (!mounted) return;
//     if (ok) {
//       setState(() => _stepOtp = true);
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('OTP sent')));
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(auth.error ?? 'Failed')),
//       );
//     }
//   }

//   Future<void> _verifyOtp() async {
//     if (_otpCtrl.text.trim().isEmpty) return;
//     final auth = context.read<AuthProvider>();
//     final ok = await auth.verifyResetOtp(email: _emailCtrl.text.trim(), otpCode: _otpCtrl.text.trim());
//     if (!mounted) return;
//     if (ok) {
//       Navigator.pushNamed(context, '/reset-password', arguments: {'email': _emailCtrl.text.trim()});
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(auth.error ?? 'Failed')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Forgot Password')),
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
//               ),
//               const SizedBox(height: 12),
//               if (_stepOtp)
//                 TextFormField(
//                   controller: _otpCtrl,
//                   decoration: const InputDecoration(labelText: 'OTP'),
//                   validator: (v) => Validators.required(v, 'OTP'),
//                 ),
//               const SizedBox(height: 20),
//               Consumer<AuthProvider>(
//                 builder: (context, auth, _) => SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: auth.loading ? null : (_stepOtp ? _verifyOtp : _sendEmail),
//                     child: auth.loading
//                         ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
//                         : Text(_stepOtp ? 'Verify OTP' : 'Send OTP'),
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

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _otpCtrl = TextEditingController();
  bool _stepOtp = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _otpCtrl.dispose();
    super.dispose();
  }

  Future<void> _sendEmail() async {
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final ok = await auth.forgotPassword(email: _emailCtrl.text.trim());
    if (!mounted) return;
    if (ok) {
      setState(() => _stepOtp = true);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('OTP sent')));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(auth.error ?? 'Failed')),
      );
    }
  }

  Future<void> _verifyOtp() async {
    if (_otpCtrl.text.trim().isEmpty) return;
    final auth = context.read<AuthProvider>();
    final ok = await auth.verifyResetOtp(
      email: _emailCtrl.text.trim(),
      otpCode: _otpCtrl.text.trim(),
    );
    if (!mounted) return;
    if (ok) {
      Navigator.pushNamed(context, '/reset-password', arguments: {'email': _emailCtrl.text.trim()});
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
                      _stepOtp ? "Email Verification" : "Forget Password",
                      style: TextStyle(
                        fontSize: w * 0.07,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.01),
                  Center(
                    child: Text(
                      _stepOtp
                          ? "We sent a 6-digit Code to"
                          : "Enter your email and we'll send you an OTP to reset your password.",
                      style: TextStyle(
                        fontSize: w * 0.04,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                  if (_stepOtp)
                    Padding(
                      padding: EdgeInsets.only(top: h * 0.01),
                      child: Center(
                        child: Text(
                          _emailCtrl.text,
                          style: TextStyle(
                            fontSize: w * 0.045,
                            color: Colors.grey[600],
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  SizedBox(height: h * 0.04),

                  /// Email Field
                  _buildValidatedTextField(
                    label: "Email Address",
                    controller: _emailCtrl,
                    validator: Validators.email,
                    readOnly: _stepOtp,
                  ),
                  SizedBox(height: h * 0.03),

                  /// OTP Field (only if step 2)
                  if (_stepOtp)
                    Column(
                      children: [
                        _buildValidatedTextField(
                          label: "Enter OTP",
                          controller: _otpCtrl,
                          validator: (v) => Validators.required(v, 'OTP'),
                        ),
                        SizedBox(height: h * 0.03),
                      ],
                    ),

                  /// Button
                  SizedBox(
                    width: double.infinity,
                    height: h * 0.065,
                    child: CustomButton(
                      title: auth.loading
                          ? "Loading..."
                          : (_stepOtp ? "Verify" : "Send OTP"),
                      onPressed: auth.loading
                          ? null
                          : (_stepOtp ? _verifyOtp : _sendEmail),
                    ),
                  ),

                  SizedBox(height: h * 0.03),

                  /// Sign in option
                  Center(
                    child: RichText(
                      text: TextSpan(
                        text: "Remember your Password? ",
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
    bool readOnly = false,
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