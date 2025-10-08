import 'package:flutter/material.dart';
import '../models/product_data.dart';
import '../widgets/category_radio_group.dart';
import '../widgets/result_dialog.dart';

// Sets up the ProductFormScreen as a stateful widget, creating the mutable state object to manage the form data.
class ProductFormScreen extends StatefulWidget {
  const ProductFormScreen({Key? key}) : super(key: key);

  @override
  State<ProductFormScreen> createState() => _ProductFormScreenState();
}

// Manages the mutable state for the product registration form, including input controllers, validation logic, and the submission handler to show the ResultDialog.
class _ProductFormScreenState extends State<ProductFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _serialController = TextEditingController();
  final _priceController = TextEditingController();
  String _selectedCategory = 'Electronics';

  @override
  void dispose() {
    _nameController.dispose();
    _serialController.dispose();
    _priceController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if(_formKey.currentState!.validate()) {
      final productData = ProductData.fromController (
        name: _nameController.text,
        serial: _serialController.text,
        price: _priceController.text,
        category: _selectedCategory,
      );
      ResultDialog.show(context, productData: productData);
    }
  }

  // Validates the product name field, returning an error message if the input is null or empty.
  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please Enter the Product Name';
    }
    return null;
  }

  // Checks the product serial number field, returning an error message if the input is null or empty.
  String? _validateSerial(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please Enter the Correct Serial Number';
    }
    return null;
  }

  // This validation function ensures the price input is not empty, is successfully parsed as a numerical value, and is strictly greater than zero.
  String? _validatePrice(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter the product price.';
    }

    final price = double.tryParse(value);

    if (price == null) {
      return 'Price must be a valid number.';
    }

    if (price <= 0) {
      return 'Price must be a positive number.'; // Fixed error message
    }

    return null;
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0), // Increased padding
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'New Product Entry',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Enter the details of the new item below.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 30),
              // --- FORM FIELDS ----
              CustomTextFormField(
                controller: _nameController,
                labelText: 'Product Name',
                prefixIcon: Icons.shopping_bag_outlined, // Updated icon
                validator: _validateName
              ),
              const SizedBox(height: 20), // Increased spacing

              CustomTextFormField(
                controller: _serialController,
                labelText: 'Serial Number',
                prefixIcon: Icons.qr_code, // Updated icon
                keyboardType: TextInputType.number,
                validator: _validateSerial
              ),
              const SizedBox(height: 20), // Increased spacing

              CustomTextFormField(
                controller: _priceController,
                labelText: 'Price',
                prefixIcon: Icons.attach_money, // Updated icon
                keyboardType: TextInputType.number,
                validator: _validatePrice
              ),
              const SizedBox(height: 30), // Increased spacing before radio group

              // --- CATEGORY WIDGET ---
              const Text(
                'Product Category',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              // Horizontal divider for visual separation
              Divider(color: Colors.grey.shade400),

              CategoryRadioGroup(
                selectedCategory: _selectedCategory,
                onChanged: (value) {
                  setState(() {
                    _selectedCategory = value;
                  });
                },
              ),

              const SizedBox(height: 40), // Increased spacing before button

              // --- SUBMIT BUTTON ---
              ElevatedButton.icon( // Changed to ElevatedButton.icon
                icon: const Icon(Icons.send_rounded),
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18), // Taller button
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12), // Rounded corners
                  ),
                  elevation: 8, // Added shadow
                ),
                label: const Text(
                  'SUBMIT PRODUCT',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold
                  ),
                )
              )
            ],
          ),
        ),
      ),
    );
  }
}