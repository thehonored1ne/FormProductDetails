import 'package:flutter/material.dart';

// Creates a reusable, theme-friendly TextFormField with border, label, and icon to maintain consistent form input styling across the app.
class CustomTextFormField extends StatelessWidget {
  final TextEditingController controller;
  final String labelText;
  final IconData prefixIcon;
  final TextInputType keyboardType;
  final String? Function(String?) validator;

  const CustomTextFormField ({
    Key? key,
    required this.controller,
    required this.labelText,
    required this.prefixIcon,
    this.keyboardType = TextInputType.text,
    required this.validator,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: labelText,
        border: const OutlineInputBorder(),
        prefixIcon: Icon(prefixIcon),
      ),
      keyboardType: keyboardType,
      validator: validator,
    );
  }
}

// Creates a reusable radio button group for selecting a product category, dynamically updating the selected option via an onChanged callback.
class CategoryRadioGroup extends StatelessWidget {
  final String selectedCategory;
  final Function(String) onChanged;

  const CategoryRadioGroup({
    Key? key,
    required this.selectedCategory,
    required this.onChanged,
  }): super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Category',
          style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),
        ),
        RadioListTile<String>(
          title: const Text('Electronics'),
          value: 'Electronics',
          groupValue: selectedCategory,
          onChanged: (value) => onChanged(value!),
        ),
        RadioListTile<String>(
          title: const Text('Furniture'),
          value: 'Furniture',
          groupValue: selectedCategory,
          onChanged: (value) => onChanged(value!),
        ),
        RadioListTile<String>(
          title: const Text('Clothing'),
          value: 'Clothing',
          groupValue: selectedCategory,
          onChanged: (value) => onChanged(value!),
        ),
      ],
    );
  }
}