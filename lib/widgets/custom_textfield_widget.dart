import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final String label;
  final TextEditingController? controller;

  final bool? obscureText;
  final String? hintText;
  final bool? isHidden;

  const CustomTextField({
    super.key,
    required this.label,
    this.controller,
    this.obscureText,
    this.hintText,
    this.isHidden,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _showPassword = false;

  @override
  Widget build(BuildContext context) {
    final h = MediaQuery.of(context).size.height;
    final w = MediaQuery.of(context).size.width;

    final usedController = widget.controller ?? TextEditingController();

    // 👇 This decides whether field should hide or show text
    final isPasswordField =
        widget.obscureText ?? (widget.label.toLowerCase() == "password");

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: TextStyle(
            fontSize: w * 0.04,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: h * 0.01),

        TextField(
          controller: usedController,

          obscureText: isPasswordField && !_showPassword,

          decoration: InputDecoration(
            hintText: widget.hintText,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: EdgeInsets.symmetric(
              vertical: h * 0.018,
              horizontal: w * 0.04,
            ),

            suffixIcon: isPasswordField
                ? IconButton(
              icon: Icon(
                _showPassword
                    ? Icons.visibility
                    : Icons.visibility_off,
              ),
              onPressed: () {
                setState(() {
                  _showPassword = !_showPassword;
                });
              },
            )
                : null,
          ),
        ),
      ],
    );
  }
}
