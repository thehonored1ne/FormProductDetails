import 'package:flutter/material.dart';
import '../models/user_data.dart';
import '../models/product_data.dart';

// Creates a modern, themed AlertDialog to display registration success and review submitted user or product data using styled RichText for clarity.
class ResultDialog extends StatelessWidget {
  // Make the fields nullable since only one might be passed
  final UserData? userData;
  final ProductData? productData;

  const ResultDialog({
    Key? key,
    this.userData,
    this.productData,
  }) : assert(userData != null || productData != null, 'Either userData or productData must be provided.'),
        super(key: key);

  // Single static show method to handle the dialog presentation
  static void show(BuildContext context, {UserData? userData, ProductData? productData}) {
    showDialog(
      context: context,
      builder: (BuildContext context) => ResultDialog(
        userData: userData,
        productData: productData,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
      // Determine which data to display
    final Map<String, dynamic> displayData;
    if (userData != null) {
      displayData = userData!.toMap();
    } else if (productData != null) {
      displayData = productData!.toMap();
    } else {
      displayData = {'Error': 'No data provided'};
    }

    // Use Theme colors for a modern look
    final Color primaryColor = Theme.of(context).colorScheme.primary;

    return AlertDialog(
      // Modern border radius for the dialog box
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16.0),
        // Subtle border to highlight the success status
        side: BorderSide(color: primaryColor, width: 2),
      ),

      title: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Success Icon for visual confirmation
          Icon(
            Icons.check_circle_outline,
            color: primaryColor,
            size: 40,
          ),
          const SizedBox(height: 10),
          Text(
            'Registration Successful! 🎉',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: primaryColor,
              fontSize: 18,
            ),
          ),
        ],
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Divider(),
          const Text(
            'Submitted Data:',
            style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
          const SizedBox(height: 10),
          ...displayData.entries.map((entry) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: RichText(
                text: TextSpan(
                  style: DefaultTextStyle.of(context).style,
                  children: <TextSpan>[
                    // Make the key (e.g., 'Name') bold
                    TextSpan(
                      text: '${entry.key}: ',
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                    ),
                    // Display the value (e.g., 'John Doe') normally
                    TextSpan(
                      text: entry.value.toString(),
                      style: const TextStyle(fontSize: 15),
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ],
         ),
         actions: [
          TextButton(
          style: TextButton.styleFrom(
            foregroundColor: primaryColor,
            textStyle: const TextStyle(fontWeight: FontWeight.bold),
          ),
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('GOT IT'),
        ),
      ],
    );
  }
}