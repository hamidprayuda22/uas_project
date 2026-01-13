import 'package:flutter/material.dart';

class FormCard extends StatelessWidget {
  final String title;
  final TextEditingController controller;
  final Color color;
  final int maxLines;
  final String? Function(String?)? validator;
  final String? hintText;

  const FormCard({
    super.key,
    required this.title,
    required this.controller,
    required this.color,
    this.maxLines = 1,
    this.validator,
    this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color.withOpacity(0.3),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color, width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.deepPurple,
            ),
          ),
          const SizedBox(height: 12),
          TextFormField(
            controller: controller,
            maxLines: maxLines,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: hintText ?? title,
              hintStyle: TextStyle(color: Colors.grey[600]),
            ),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            validator: validator,
          ),
        ],
      ),
    );
  }
}