import 'package:flutter/material.dart';
import '../models/user_data.dart';
import '../widgets/form_fields.dart';
import '../widgets/result_dialog.dart';

// Establishes the FormScreen as a StatefulWidget, which means it can manage internal state, and directs Flutter to create its associated State object.
class FormScreen extends StatefulWidget {
  const FormScreen({Key? key}) : super(key: key);

  @override
  State<FormScreen> createState() => _FormScreenState();

}

// Manages the user registration form state, including input controllers, validation logic, submission, and rendering the form with modern UI styling
class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  String _selectedGender = 'Male';
  // Assuming GenderRadioGroup class name is correct based on usage

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if(_formKey.currentState!.validate()) {
      final userData = UserData.fromController (
        name: _nameController.text,
        email: _emailController.text,
        phone: _phoneController.text,
        gender: _selectedGender,
      );
      ResultDialog.show(context, userData: userData);
    }
  }

  // Defines a basic validation function to ensure the text input field is not empty.
  String? _validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your Full Name';
    }
    return null;
  }

  // Provides email validation by checking for empty input, then using a regular expression to verify a standard email format.
  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your Email Address';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if(!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }

  // Checks if the phone number field is empty, and then validates that the input contains at least 8 digits after removing all non-digit characters.
  String? _validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your Phone Number';
    }
    if (value.replaceAll(RegExp(r'\D'), '').length < 8) {
      return 'Please enter a valid phone number.';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    // Get theme colors for consistent styling
    final primaryColor = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0), // Increased padding
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // --- MODERN HEADER ---
              Text(
                'New User Registration',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Enter your details to create a new user account.',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
              ),
              const SizedBox(height: 30),
              // --- END HEADER ---

              // --- TEXT FIELDS ---

              CustomTextFormField(
                controller: _nameController,
                labelText: 'Full Name',
                prefixIcon: Icons.person_outline, // Updated icon
                validator: _validateName
              ),
              const SizedBox(height: 20), // Increased spacing

              CustomTextFormField(
                controller: _emailController,
                labelText: 'Email Address', // Updated label
                prefixIcon: Icons.alternate_email, // Updated icon
                keyboardType: TextInputType.emailAddress,
                validator: _validateEmail
              ),
              const SizedBox(height: 20), // Increased spacing

              CustomTextFormField(
                controller: _phoneController,
                labelText: 'Phone Number',
                prefixIcon: Icons.phone_android, // Updated icon
                keyboardType: TextInputType.phone,
                validator: _validatePhone
              ),
              const SizedBox(height: 30), // Increased spacing before radio group

              // --- GENDER SELECTION ---
              const Text(
                'Select Gender',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
              // Horizontal divider for visual separation
              Divider(color: Colors.grey.shade400),

              // Note: Assuming GenderRadioGroup exists and is accessible
              GenderRadioGroup(
                selectedGender: _selectedGender,
                onChanged: (value) {
                  setState(() {
                    _selectedGender = value;
                  });
                },
              ),

              const SizedBox(height: 40), // Increased spacing before button

              // --- MODERN SUBMIT BUTTON ---
              ElevatedButton.icon( // Changed to ElevatedButton.icon
                icon: const Icon(Icons.person_add_alt_1),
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
                label: const Text( // Use 'label' instead of 'child'
                  'REGISTER USER',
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