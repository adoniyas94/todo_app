import 'package:flutter/material.dart';
import '../theme/app_palette.dart';

class InputField extends StatelessWidget {
  final AppPalette palette;
  final String label;
  final String hint;
  final IconData icon;
  final bool isPassword; // show an eye icon?
  final bool hidden; // are the letters hidden right now?
  final VoidCallback? onEyeTap; // what to do when the eye is tapped
  final TextEditingController? controller;

  const InputField({
    super.key,
    required this.palette,
    required this.label,
    required this.hint,
    required this.icon,
    this.isPassword = false,
    this.hidden = false,
    this.onEyeTap,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final p = palette;
    const double dotSize = 11;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            color: p.textMuted,
          ),
        ),
        const SizedBox(height: 6),
        TextField(
          obscureText: isPassword && hidden,
          obscuringCharacter: '●',
          controller: controller,
          style: TextStyle(
            color: p.textMain,
            fontSize: (isPassword && hidden) ? dotSize : 15,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: p.textMuted, fontSize: 15),
            prefixIcon: Icon(icon, color: p.primary),
            suffixIcon: isPassword
                ? IconButton(
                    icon: Icon(
                      hidden
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      color: p.textMuted,
                      size: 22,
                    ),
                    onPressed: onEyeTap,
                  )
                : null,
            filled: true,
            fillColor: p.inputBg,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: p.cardBorder),
            ),
          ),
        ),
      ],
    );
  }
}
