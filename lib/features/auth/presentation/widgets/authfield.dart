import 'package:flutter/material.dart';

class AuthField extends StatefulWidget {
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final String? label;
  final String? hintText;
  final bool isObscureText;

  const AuthField({
    Key? key,
    required this.controller,
    this.validator,
    this.label,
    this.hintText,
    this.isObscureText = false,
  }) : super(key: key);

  @override
  State<AuthField> createState() => _AuthFieldState();
}

class _AuthFieldState extends State<AuthField> {
  late TextEditingController _controller;
  late String? Function(String?)? _validator;
  late String? _label;
  late String? _hintText;
  late bool _isObscureText;

  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _controller = widget.controller;
    _validator = widget.validator;
    _label = widget.label;
    _hintText = widget.hintText;
    _isObscureText = widget.isObscureText;

    _focusNode.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final brightness = MediaQuery.of(context).platformBrightness;

    return Container(
      decoration: _focusNode.hasFocus
          ? BoxDecoration(
              color: Theme.of(context).colorScheme.secondary.withOpacity(0.5),
              border: Border.all(
                color: brightness == Brightness.dark
                    ? Theme.of(context).colorScheme.surfaceDim.withOpacity(0.3)
                    : Theme.of(context).colorScheme.outline,
              ),
              borderRadius: BorderRadius.circular(12),
            )
          : BoxDecoration(
              color: Theme.of(context).colorScheme.secondary.withOpacity(0.5),
              border: Border.all(
                color: Colors.transparent,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
      child: TextFormField(
        controller: _controller,
        focusNode: _focusNode,
        obscureText: _isObscureText,
        validator: _validator,
        style: TextStyle(
          color: Theme.of(context).colorScheme.onSurface,
          height: 1.3,
          letterSpacing: -0.4,
        ),
        decoration: InputDecoration(
          contentPadding: const EdgeInsets.fromLTRB(12, 12, 12, 10),
          border: InputBorder.none,
          labelText: _label,
          labelStyle: TextStyle(
            color: Theme.of(context).colorScheme.tertiary,
          ),
          hintText: _hintText,
          hintStyle: TextStyle(
            color: Theme.of(context).colorScheme.surfaceDim.withOpacity(0.5),
            fontWeight: FontWeight.normal,
          ),
          floatingLabelBehavior: FloatingLabelBehavior.always,
        ),
      ),
    );
  }
}
