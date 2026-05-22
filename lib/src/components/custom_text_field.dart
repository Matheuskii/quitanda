import 'package:flutter/material.dart';

class CustomTextField extends StatefulWidget {
  final IconData icon;
  final String label;
  final bool isObscure;

  const CustomTextField({
    super.key,
    required this.icon,
    required this.label,
    this.isObscure = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _obscureText;
  late IconData _currentIcon;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.isObscure;
    _currentIcon = Icons.visibility;
  }
  // tem que transformar em stateful pois o stateless como diz o nome, n permite mudanças de estado dentro de sua classe, e nesse caso logo abaixo desse comentário nós fazemos uma mudança de estado do _obscureText, q controla a visibilidade do texto, e a mudança do Icon, para visibility off e

  void _togglePasswordVisibility() {
    setState(() {
      _obscureText = !_obscureText;
      _currentIcon = _obscureText ? Icons.visibility : Icons.visibility_off;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        obscureText: _obscureText,
        decoration: InputDecoration(
          suffixIcon: widget.isObscure
              ? IconButton(
                  onPressed: _togglePasswordVisibility,
                  icon: Icon(_currentIcon),
                )
              : null,
          prefixIcon: Icon(widget.icon),
          labelText: widget.label,
          isDense: true,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
        ),
      ),
    );
  }
}
