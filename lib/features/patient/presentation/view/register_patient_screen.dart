import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../../../../features/branch/presentation/provider/branch_provider.dart';
import '../../../../features/treatment/presentation/provider/treatment_provider.dart';
import '../../../../general/widgets/custom_loading.dart';
import '../../../../general/widgets/custom_material_button.dart';
import '../provider/patient_provider.dart';
import 'widgets/patient_registration_form.dart';

class RegisterPatientScreen extends StatefulWidget {
  const RegisterPatientScreen({super.key});

  @override
  State<RegisterPatientScreen> createState() => _RegisterPatientScreenState();
}

class _RegisterPatientScreenState extends State<RegisterPatientScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<BranchProvider>().loadBranches();
      context.read<TreatmentProvider>().loadTreatments();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),

        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Consumer3<PatientProvider, BranchProvider, TreatmentProvider>(
        builder:
            (
              context,
              patientProvider,
              branchProvider,
              treatmentProvider,
              child,
            ) {
              if (branchProvider.isLoading || treatmentProvider.isLoading) {
                return const CustomLoading(message: 'Loading data...');
              }

              if (branchProvider.errorMessage != null ||
                  treatmentProvider.errorMessage != null) {
                return _buildErrorState(
                  context,
                  branchProvider,
                  treatmentProvider,
                );
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Text(
                      'Register',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                        color: Colors.black,
                      ),
                    ),
                  ),
                  Expanded(
                    child: PatientRegistrationForm(
                      branches: branchProvider.branches,
                      treatments: treatmentProvider.treatments,
                    ),
                  ),
                ],
              );
            },
      ),
    );
  }

  Widget _buildErrorState(
    BuildContext context,
    BranchProvider branchProvider,
    TreatmentProvider treatmentProvider,
  ) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline, size: 64, color: Colors.red[300]),
            const Gap(16),
            Text(
              'Error loading data',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const Gap(8),
            Text(
              branchProvider.errorMessage ??
                  treatmentProvider.errorMessage ??
                  'Unknown error',
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
            ),
            const Gap(24),
            CustomMaterialButton(
              text: 'Retry',
              onPressed: () {
                context.read<BranchProvider>().loadBranches();
                context.read<TreatmentProvider>().loadTreatments();
              },
            ),
          ],
        ),
      ),
    );
  }
}
