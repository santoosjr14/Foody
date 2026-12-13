import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomFormfiled extends StatefulWidget {
  const CustomFormfiled({
    super.key,
    required this.hint,
    required this.isPssword,
    this.controller,
    this.validator,
  });

  final String hint;
  final bool isPssword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;

  @override
  State<CustomFormfiled> createState() => _CustomFormfiledState();
}

class _CustomFormfiledState extends State<CustomFormfiled> {
  late bool _obscureText;

  @override
  void initState() {
    _obscureText = widget.isPssword;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: TextFormField(
        controller: widget.controller,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please fill ${widget.hint}';
          }

          return widget.validator?.call(value);
        },
        obscureText: _obscureText,
        cursorColor: Colors.white,
        inputFormatters: [
          if (widget.hint == 'Name') LengthLimitingTextInputFormatter(30),
        ],
        decoration: InputDecoration(
          suffixIcon: widget.isPssword == true
              ? GestureDetector(
                  onTap: () {
                    setState(() {
                      _obscureText = !_obscureText;
                    });
                  },
                  child: _obscureText
                      ? Icon(Icons.visibility_off)
                      : Icon(Icons.visibility),
                )
              : null,
          fillColor: Colors.white,
          filled: true,
          hintText: widget.hint,
          hintStyle: TextStyle(color: Colors.black54),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.black54),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.black54),
          ),
        ),
      ),
    );
  }
}
