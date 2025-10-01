import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';

import '../../../../general/utils/app_colors.dart';
import '../../../../general/widgets/custom_material_button.dart';
import '../../data/patient_model.dart';
import 'widgets/pdf_generator.dart';

class BookingDetailsScreen extends StatelessWidget {
  final Patient patient;

  const BookingDetailsScreen({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Details'),
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: () => _generatePDF(context),
            tooltip: 'Generate PDF',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Patient Information Card
            _buildSectionCard(
              title: 'Patient Information',
              icon: Icons.person,
              children: [
                _buildDetailRow('Name', patient.name),
                _buildDetailRow('Phone', patient.phone),
                _buildDetailRow('Address', patient.address),
                _buildDetailRow(
                  'Executive',
                  patient.executive != 'null' ? patient.executive : 'N/A',
                ),
              ],
            ),

            const Gap(16),

            // Booking Information Card
            _buildSectionCard(
              title: 'Booking Information',
              icon: Icons.calendar_today,
              children: [
                _buildDetailRow(
                  'Booking Date',
                  patient.dateAndTime.isNotEmpty
                      ? DateFormat(
                          'dd MMMM yyyy, hh:mm a',
                        ).format(DateTime.parse(patient.dateAndTime))
                      : 'N/A',
                ),
                _buildDetailRow('Payment Type', patient.payment),
                _buildDetailRow(
                  'Status',
                  patient.isActive ? 'Active' : 'Inactive',
                  valueColor: patient.isActive ? Colors.green : Colors.red,
                ),
              ],
            ),

            const Gap(16),

            // Branch Information Card
            _buildSectionCard(
              title: 'Branch Details',
              icon: Icons.location_on,
              children: [
                _buildDetailRow('Branch Name', patient.branch.name),
                _buildDetailRow('Location', patient.branch.location),
                _buildDetailRow('Phone', patient.branch.phone),
                _buildDetailRow('Email', patient.branch.mail),
                _buildDetailRow('Address', patient.branch.address),
                _buildDetailRow('GST Number', patient.branch.gst),
              ],
            ),

            const Gap(16),

            // Treatment Details Card
            _buildSectionCard(
              title: 'Treatment Details',
              icon: Icons.medical_services,
              children: [
                if (patient.patientDetails.isEmpty)
                  _buildDetailRow('Treatments', 'No treatments assigned')
                else
                  ...patient.patientDetails.asMap().entries.map((entry) {
                    final index = entry.key;
                    final treatment = entry.value;
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (index > 0) const Divider(height: 24),
                        Text(
                          'Treatment ${index + 1}',
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Color(0XFF006837),
                          ),
                        ),
                        const Gap(8),
                        _buildDetailRow('Name', treatment.treatmentName),
                        _buildDetailRow(
                          'Male Count',
                          treatment.maleCount.toString(),
                        ),
                        _buildDetailRow(
                          'Female Count',
                          treatment.femaleCount.toString(),
                        ),
                      ],
                    );
                  }),
              ],
            ),

            const Gap(16),

            // Payment Summary Card
            _buildSectionCard(
              title: 'Payment Summary',
              icon: Icons.account_balance_wallet,
              children: [
                _buildDetailRow(
                  'Total Amount',
                  '₹${patient.totalAmount.toStringAsFixed(2)}',
                  isBold: true,
                ),
                _buildDetailRow(
                  'Discount',
                  '₹${patient.discountAmount.toStringAsFixed(2)}',
                  valueColor: Colors.green,
                ),
                _buildDetailRow(
                  'Advance Paid',
                  '₹${patient.advanceAmount.toStringAsFixed(2)}',
                  valueColor: Colors.blue,
                ),
                const Divider(height: 20),
                _buildDetailRow(
                  'Balance Amount',
                  '₹${patient.balanceAmount.toStringAsFixed(2)}',
                  isBold: true,
                  valueColor: patient.balanceAmount > 0
                      ? Colors.red
                      : Colors.green,
                ),
              ],
            ),

            const Gap(16),

            // System Information Card
            _buildSectionCard(
              title: 'System Information',
              icon: Icons.info_outline,
              children: [
                _buildDetailRow('Booking ID', patient.id.toString()),
                _buildDetailRow(
                  'Created At',
                  patient.createdAt.isNotEmpty
                      ? DateFormat(
                          'dd MMM yyyy, hh:mm a',
                        ).format(DateTime.parse(patient.createdAt))
                      : 'N/A',
                ),
                _buildDetailRow(
                  'Last Updated',
                  patient.updatedAt.isNotEmpty
                      ? DateFormat(
                          'dd MMM yyyy, hh:mm a',
                        ).format(DateTime.parse(patient.updatedAt))
                      : 'N/A',
                ),
              ],
            ),

            const Gap(24),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: CustomMaterialButton(
          text: 'Download PDF',
          onPressed: () => _generatePDF(context),
        ),
      ),
    );
  }

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 0,
      color: AppColors.containerGrey,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(icon, color: AppColors.primary, size: 20),
                ),
                const Gap(12),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const Gap(16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(
    String label,
    String value, {
    bool isBold = false,
    Color? valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 2,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const Gap(8),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isBold ? FontWeight.w600 : FontWeight.w400,
                color: valueColor ?? Colors.black,
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  void _generatePDF(BuildContext context) async {
    try {
      // Show loading indicator
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => const Center(child: CircularProgressIndicator()),
      );

      // Convert Patient to PatientUpdateRequest for PDF generation
      final patientRequest = PatientUpdateRequest(
        name: patient.name,
        user: patient.user,
        payment: patient.payment,
        phone: patient.phone,
        address: patient.address,
        price: patient.price,
        totalAmount: patient.totalAmount,
        discountAmount: patient.discountAmount,
        advanceAmount: patient.advanceAmount,
        balanceAmount: patient.balanceAmount,
        dateAndTime: patient.dateAndTime,
        id: patient.id.toString(),
        branchId: patient.branch.id,
        treatmentIds: patient.patientDetails.map((e) => e.treatmentId).toList(),
        maleTreatmentIds: patient.patientDetails
            .where((e) => e.maleCount > 0)
            .map((e) => e.treatmentId)
            .toList(),
        femaleTreatmentIds: patient.patientDetails
            .where((e) => e.femaleCount > 0)
            .map((e) => e.treatmentId)
            .toList(),
        maleCount: patient.patientDetails.fold(
          0,
          (sum, e) => sum + e.maleCount,
        ),
        femaleCount: patient.patientDetails.fold(
          0,
          (sum, e) => sum + e.femaleCount,
        ),
      );

      // Generate PDF
      await PdfGenerator.generatePatientPDF(patientRequest);

      // Close loading dialog
      if (context.mounted) {
        Navigator.of(context).pop();
      }
    } catch (e) {
      // Close loading dialog
      if (context.mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error generating PDF: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }
}
