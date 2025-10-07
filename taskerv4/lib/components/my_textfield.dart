import 'package:flutter/material.dart';

class MyTextField extends StatelessWidget {
  final String hintText;
  final bool obscureText;
  // final TextEditingController controller;
  final FocusNode ? focusNode;

  const MyTextField({
    super.key,
    required this.hintText,
    required this.obscureText,
    // required this.controller,
    this.focusNode
  });

  @override
  Widget build(BuildContext context) {
    /*
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 48.0),
      child: TextFormField(
        keyboardType: TextInputType.emailAddress,
        decoration: InputDecoration(
          labelText: 'Email',
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25.0),
            borderSide: BorderSide(color: const Color.fromRGBO(45, 49, 66, 100), width: 2.0),
          ),
          filled: true,
          fillColor: const Color.fromRGBO(234, 235, 237, 1),
          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25.0),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25.0),
            borderSide: const BorderSide(color: Colors.deepOrange, width: 2.0),
          ),
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter your email';
          }
          if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
            return 'Enter a valid email address';
          }
          return null;
        },
      ),
    );

    */
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25.0),
      child: TextField(
        obscureText: obscureText,
        // controller: controller,
        focusNode: focusNode,
        decoration: InputDecoration(
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: const Color.fromRGBO(45, 49, 66, 1),
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(40)
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: const Color.fromRGBO(45, 49, 66, 1),
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(40)
          ),
          fillColor: Theme.of(context).colorScheme.secondary,
          filled: true,
          labelText: hintText,
          labelStyle: TextStyle(
            color: Color.fromRGBO(45, 49, 66, 0.6),
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5
          ),
          prefixText: " ",
        ),
      ),
    );
    
    
  }
}

                