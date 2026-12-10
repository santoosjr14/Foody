import 'package:flutter/material.dart';

class CustomFormfiled extends StatefulWidget {
  const CustomFormfiled({
    super.key,
    required this.hint,
    required this.isPssword,
    this.controller,
  });
  final String hint;
  final bool isPssword;
  final TextEditingController? controller;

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
    // TextEditingController controller = TextEditingController();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: TextFormField(
        controller: widget.controller,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'plaese fill ${widget.hint} ';
          }
          null;
          return null;
        },
        obscureText: _obscureText,
        cursorColor: Colors.white,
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
