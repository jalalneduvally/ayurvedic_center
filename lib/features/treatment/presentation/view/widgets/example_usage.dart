// EXAMPLE USAGE OF TREATMENT SELECTION DIALOG
// This file shows how to integrate the treatment dialog into your app

/*
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../general/services/easy_navigator.dart';
import '../../../../../general/utils/app_colors.dart';
import '../../provider/treatment_provider.dart';
import 'treatment_selection_dialog.dart';

// Example 1: Using it from a button
void showTreatmentDialogFromButton(BuildContext context) {
  final provider = context.read<TreatmentProvider>();
  
  // Make sure treatments are loaded
  if (provider.treatments.isEmpty) {
    provider.loadTreatments().then((_) {
      if (provider.treatments.isNotEmpty) {
        _showDialog(context, provider);
      }
    });
  } else {
    _showDialog(context, provider);
  }
}

void _showDialog(BuildContext context, TreatmentProvider provider) {
  showDialog(
    context: context,
    builder: (context) => TreatmentSelectionDialog(
      treatments: provider.treatments,
      onSave: (treatment, maleCount, femaleCount) {
        // Handle the saved data here
        print('Treatment: ${treatment.name}');
        print('Male count: $maleCount');
        print('Female count: $femaleCount');
        
        // You can store this data in your provider or send to API
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              'Added ${treatment.name}: $maleCount male(s), $femaleCount female(s)',
            ),
            backgroundColor: AppColors.primary,
          ),
        );
      },
    ),
  );
}

// Example 2: Button widget to trigger the dialog
class AddTreatmentButton extends StatelessWidget {
  const AddTreatmentButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => showTreatmentDialogFromButton(context),
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFB5E5C6),
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(vertical: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 0,
      ),
      child: const Text(
        '+ Add Treatments',
        style: TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// Example 3: Navigate to the Treatment List Screen
void navigateToTreatmentScreen(BuildContext context) {
  EasyNavigator.push(
    context: context,
    page: const TreatmentListScreen(),
  );
}
*/
