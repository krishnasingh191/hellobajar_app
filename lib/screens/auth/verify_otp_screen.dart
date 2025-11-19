// import 'package:flutter/material.dart';
// import 'package:hellobajar/core/utils/validators.dart';
// import 'package:hellobajar/providers/auth_provider.dart';
// import 'package:provider/provider.dart';

// class VerifyOtpScreen extends StatefulWidget {
//   const VerifyOtpScreen({super.key});

//   @override
//   State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
// }

// class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _otpCtrl = TextEditingController();
//   String? _email;

//   @override
//   void didChangeDependencies() {
//     super.didChangeDependencies();
//     _email = (ModalRoute.of(context)?.settings.arguments as String?) ?? _email;
//   }

//   @override
//   void dispose() {
//     _otpCtrl.dispose();
//     super.dispose();
//   }

//   Future<void> _submit() async {
//     if (_email == null) return;
//     if (!_formKey.currentState!.validate()) return;
//     final auth = context.read<AuthProvider>();
//     final ok = await auth.verifyOtp(email: _email!, otpCode: _otpCtrl.text.trim());
//     if (!mounted) return;
//     if (ok) {
//       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Verified. Please login.')));
//       Navigator.pushReplacementNamed(context, '/login');
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(auth.error ?? 'Verification failed')),
//       );
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text('Verify OTP')),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               Text('OTP sent to ${_email ?? ''}'),
//               const SizedBox(height: 12),
//               TextFormField(
//                 controller: _otpCtrl,
//                 decoration: const InputDecoration(labelText: '6-digit OTP'),
//                 validator: (v) => Validators.required(v, 'OTP'),
//                 keyboardType: TextInputType.number,
//               ),
//               const SizedBox(height: 20),
//               Consumer<AuthProvider>(
//                 builder: (context, auth, _) => SizedBox(
//                   width: double.infinity,
//                   child: ElevatedButton(
//                     onPressed: auth.loading ? null : _submit,
//                     child: auth.loading
//                         ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2))
//                         : const Text('Verify'),
//                   ),
//                 ),
//               ),
//               Consumer<AuthProvider>(
//                 builder: (context, auth, _) => TextButton(
//                   onPressed: (_email == null || auth.loading)
//                       ? null
//                       : () async {
//                           final ok = await auth.resendOtp(email: _email!);
//                           if (!mounted) return;
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             SnackBar(content: Text(ok ? 'OTP resent' : (auth.error ?? 'Failed to resend'))),
//                           );
//                         },
//                   child: const Text('Resend OTP'),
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

class VerifyOtpScreen extends StatefulWidget {
  const VerifyOtpScreen({super.key});

  @override
  State<VerifyOtpScreen> createState() => _VerifyOtpScreenState();
}

class _VerifyOtpScreenState extends State<VerifyOtpScreen> {
  final _formKey = GlobalKey<FormState>();
  final _otpCtrl = TextEditingController();
  String? _email;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _email = (ModalRoute.of(context)?.settings.arguments as String?) ?? _email;
  }

  @override
  void dispose() {
    _otpCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_email == null) return;
    if (!_formKey.currentState!.validate()) return;
    final auth = context.read<AuthProvider>();
    final ok = await auth.verifyOtp(email: _email!, otpCode: _otpCtrl.text.trim());
    if (!mounted) return;
    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Verified. Please login.')));
      Navigator.pushReplacementNamed(context, '/login');
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(auth.error ?? 'Verification failed')),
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
                      "Email Verification",
                      style: TextStyle(
                        fontSize: w * 0.07,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.01),
                  Center(
                    child: Text(
                      "We sent a 6-digit Code to",
                      style: TextStyle(
                        fontSize: w * 0.04,
                        color: Colors.grey[600],
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.01),
                  Center(
                    child: Text(
                      _email ?? '',
                      style: TextStyle(
                        fontSize: w * 0.045,
                        color: Colors.grey[600],
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: h * 0.04),

                  /// OTP Field
                  _buildValidatedTextField(
                    label: "Enter OTP",
                    controller: _otpCtrl,
                    validator: (v) => Validators.required(v, 'OTP'),
                  ),
                  SizedBox(height: h * 0.03),

                  /// Verify Button
                  SizedBox(
                    width: double.infinity,
                    height: h * 0.065,
                    child: CustomButton(
                      title: auth.loading ? "Loading..." : "Verify",
                      onPressed: auth.loading ? null : _submit,
                    ),
                  ),

                  SizedBox(height: h * 0.03),

                  /// Resend OTP
                  Center(
                    child: TextButton(
                      onPressed: (_email == null || auth.loading)
                          ? null
                          : () async {
                              final ok = await auth.resendOtp(email: _email!);
                              if (!mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(ok ? 'OTP resent' : (auth.error ?? 'Failed to resend')),
                                ),
                              );
                            },
                      child: const Text('Resend OTP'),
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