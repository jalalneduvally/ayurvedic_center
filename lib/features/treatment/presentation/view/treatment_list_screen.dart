import 'package:ayurvedic_centre/general/services/custom_toast.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../../../../general/utils/app_colors.dart';
import '../provider/treatment_provider.dart';
import 'widgets/treatment_selection_dialog.dart';

class TreatmentListScreen extends StatefulWidget {
  const TreatmentListScreen({super.key});

  @override
  State<TreatmentListScreen> createState() => _TreatmentListScreenState();
}

class _TreatmentListScreenState extends State<TreatmentListScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<TreatmentProvider>().loadTreatments();
    });
  }

  void _showAddTreatmentDialog() {
    final provider = context.read<TreatmentProvider>();

    if (provider.treatments.isEmpty) {
      CToast.error(msg: 'No treatments available. Please try again later.');

      return;
    }

    showDialog(
      context: context,
      builder: (context) => TreatmentSelectionDialog(
        treatments: provider.treatments,
        onSave: (treatment, maleCount, femaleCount) {
          // Handle the saved treatment data here
          CToast.success(
            msg:
                'Added ${treatment.name}: $maleCount male(s), $femaleCount female(s)',
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBG,
      appBar: AppBar(
        title: const Text('Treatments'),
        backgroundColor: AppColors.scaffoldBG,
        elevation: 0,
        foregroundColor: AppColors.lightBlack,
      ),
      body: Consumer<TreatmentProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            );
          }

          if (provider.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.error_outline, color: AppColors.red, size: 60),
                  const Gap(16),
                  Text(
                    'Error loading treatments',
                    style: TextStyle(fontSize: 18, color: AppColors.lightBlack),
                  ),
                  const Gap(8),
                  Text(
                    provider.errorMessage!,
                    style: TextStyle(fontSize: 14, color: AppColors.darkerGrey),
                    textAlign: TextAlign.center,
                  ),
                  const Gap(16),
                  ElevatedButton(
                    onPressed: () => provider.loadTreatments(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                // You can add a list of treatments here if needed
                const Spacer(),

                // Add Treatments Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _showAddTreatmentDialog,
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
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
