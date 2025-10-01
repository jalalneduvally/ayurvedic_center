import 'dart:developer';

import 'package:ayurvedic_centre/features/branch/data/branch_model.dart'
    as branch_model;
import 'package:ayurvedic_centre/features/treatment/data/treatment_model.dart'
    as treatment_model;
import 'package:ayurvedic_centre/features/treatment/presentation/view/widgets/treatment_selection_dialog.dart';
import 'package:ayurvedic_centre/general/services/custom_toast.dart';
import 'package:ayurvedic_centre/general/services/easy_navigator.dart';
import 'package:ayurvedic_centre/general/utils/app_colors.dart';
import 'package:ayurvedic_centre/general/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:form_validator/form_validator.dart';
import 'package:gap/gap.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../../../../../general/widgets/custom_material_button.dart';
import '../../../data/patient_model.dart';
import '../../provider/patient_provider.dart';
import 'pdf_generator.dart';

// Data class to store treatment selections
class TreatmentSelection {
  final treatment_model.Treatment treatment;
  final int maleCount;
  final int femaleCount;

  TreatmentSelection({
    required this.treatment,
    required this.maleCount,
    required this.femaleCount,
  });

  int get totalCount => maleCount + femaleCount;
}

class PatientRegistrationForm extends StatefulWidget {
  final List<branch_model.Branch> branches;
  final List<treatment_model.Treatment> treatments;

  const PatientRegistrationForm({
    super.key,
    required this.branches,
    required this.treatments,
  });

  @override
  State<PatientRegistrationForm> createState() =>
      _PatientRegistrationFormState();
}

class _PatientRegistrationFormState extends State<PatientRegistrationForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _executiveController = TextEditingController();
  final _paymentController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();
  final _totalAmountController = TextEditingController();
  final _discountAmountController = TextEditingController();
  final _advanceAmountController = TextEditingController();
  final _balanceAmountController = TextEditingController();
  final _treatmentDateController = TextEditingController();

  int? _selectedBranchId;
  final List<TreatmentSelection> _selectedTreatments = [];
  String? _selectedPaymentOption;
  DateTime? _selectedTreatmentDate;
  String? _selectedHour;
  String? _selectedMinutes;

  @override
  void initState() {
    super.initState();
    _totalAmountController.addListener(_calculateBalance);
    _discountAmountController.addListener(_calculateBalance);
    _advanceAmountController.addListener(_calculateBalance);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _executiveController.dispose();
    _paymentController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    _totalAmountController.dispose();
    _discountAmountController.dispose();
    _advanceAmountController.dispose();
    _balanceAmountController.dispose();
    _treatmentDateController.dispose();
    super.dispose();
  }

  void _calculateBalance() {
    final total = double.tryParse(_totalAmountController.text) ?? 0;
    final discount = double.tryParse(_discountAmountController.text) ?? 0;
    final advance = double.tryParse(_advanceAmountController.text) ?? 0;
    final balance = total - discount - advance;
    _balanceAmountController.text = balance.toStringAsFixed(2);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomTextField(
                    controller: _nameController,
                    hinText: 'Enter your full name',
                    aboveText: 'Name',
                    validator: ValidationBuilder().required().build(),
                  ),

                  const Gap(8),
                  CustomTextField(
                    controller: _executiveController,
                    hinText: 'Enter executive',
                    aboveText: 'Executive',
                    validator: ValidationBuilder().required().build(),
                  ),

                  const Gap(8),
                  CustomTextField(
                    controller: _phoneController,
                    hinText: 'Enter your phone number',
                    aboveText: 'Phone Number',
                    keyboardType: TextInputType.phone,
                    validator: ValidationBuilder().required().phone().build(),
                  ),
                  const Gap(8),
                  CustomTextField(
                    controller: _addressController,
                    hinText: 'Enter your address',
                    aboveText: 'Address',
                    maxLines: 3,
                    validator: ValidationBuilder().required().build(),
                  ),
                  const Gap(24),

                  // Branch Selection
                  _buildBranchDropdown(),
                  const Gap(24),

                  // Treatment Selection
                  _buildTreatmentSelection(),
                  const Gap(24),

                  _buildPaymentOptionSection(),
                  const Gap(8),

                  // Amount Information
                  CustomTextField(
                    controller: _totalAmountController,
                    hinText: 'Enter your total amount',
                    aboveText: 'Total Amount',
                    keyboardType: TextInputType.number,
                    validator: ValidationBuilder().required().build(),
                  ),
                  const Gap(8),
                  CustomTextField(
                    controller: _discountAmountController,
                    hinText: 'Enter your discount amount',
                    aboveText: 'Discount',
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Discount amount is required';
                      }
                      final discount = double.tryParse(value);
                      if (discount == null) {
                        return 'Please enter a valid number';
                      }
                      final total =
                          double.tryParse(_totalAmountController.text) ?? 0;
                      if (discount > total) {
                        return 'Discount cannot be greater than total amount';
                      }
                      return null;
                    },
                  ),
                  const Gap(8),
                  CustomTextField(
                    controller: _advanceAmountController,
                    hinText: 'Enter your advance amount',
                    aboveText: 'Advance Amount',
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Advance amount is required';
                      }
                      final advance = double.tryParse(value);
                      if (advance == null) {
                        return 'Please enter a valid number';
                      }
                      final total =
                          double.tryParse(_totalAmountController.text) ?? 0;
                      if (advance > total) {
                        return 'Advance cannot be greater than total amount';
                      }
                      return null;
                    },
                  ),
                  const Gap(8),
                  CustomTextField(
                    controller: _balanceAmountController,
                    hinText: 'Enter your balance amount',
                    aboveText: 'Balance Amount',
                    keyboardType: TextInputType.number,
                    readOnly: true,
                  ),
                  const Gap(8),
                  _buildTreatmentDateField(),
                  const Gap(8),
                  _buildTreatmentTimeField(),
                  const Gap(32),

                  // Submit Button
                  Consumer<PatientProvider>(
                    builder: (context, patientProvider, child) {
                      return CustomMaterialButton(
                        text: 'Register Patient',
                        onPressed: patientProvider.isLoading
                            ? null
                            : _submitForm,
                        isLoading: patientProvider.isLoading,
                      );
                    },
                  ),
                  const Gap(16),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBranchDropdown() {
    return DropdownButtonFormField<int>(
      initialValue: _selectedBranchId,
      decoration: InputDecoration(
        labelText: 'Select Branch',
        labelStyle: TextStyle(
          fontWeight: FontWeight.w300,
          fontSize: 14,
          color: AppColors.black,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.darkGrey),
        ),
        hintStyle: TextStyle(fontWeight: FontWeight.w300, fontSize: 14),
        filled: true,
        fillColor: AppColors.containerGrey,
        hintText: 'Select Branch',
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.darkGrey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.darkGrey),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.darkGrey),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: AppColors.darkGrey),
        ),
        errorStyle: TextStyle(fontWeight: FontWeight.w300, fontSize: 14),
      ),
      items: widget.branches.map((branch) {
        return DropdownMenuItem<int>(
          value: int.tryParse(branch.id.toString()) ?? 0,
          child: Text(branch.name),
        );
      }).toList(),
      onChanged: (value) {
        setState(() {
          _selectedBranchId = value;
        });
      },
      validator: (value) {
        if (value == null) {
          return 'Please select a branch';
        }
        return null;
      },
    );
  }

  Widget _buildTreatmentSelection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Section Title
        Text(
          'Treatments',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: AppColors.lightBlack,
          ),
        ),
        const Gap(12),

        // Selected Treatments List
        if (_selectedTreatments.isNotEmpty) ...[
          ..._selectedTreatments.asMap().entries.map((entry) {
            final index = entry.key;
            final selection = entry.value;
            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.containerGrey,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppColors.grey),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${index + 1}.',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  Gap(8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          selection.treatment.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.lightBlack,
                          ),
                        ),
                        const Gap(4),
                        Row(
                          children: [
                            Text(
                              'Male',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.primary,
                              ),
                            ),
                            Container(
                              width: 44,
                              height: 26,
                              margin: const EdgeInsets.only(left: 8),
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.darkGrey),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Center(
                                child: Text(
                                  '${selection.maleCount}',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.primary,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                            Spacer(),
                            Text(
                              'Female',
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.primary,
                              ),
                            ),
                            Container(
                              width: 44,
                              height: 26,
                              margin: const EdgeInsets.only(left: 8),
                              decoration: BoxDecoration(
                                border: Border.all(color: AppColors.darkGrey),
                                borderRadius: BorderRadius.circular(5),
                              ),
                              child: Center(
                                child: Text(
                                  '${selection.femaleCount}',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w400,
                                    color: AppColors.primary,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Gap(16),
                  Column(
                    children: [
                      InkWell(
                        onTap: () {
                          setState(() {
                            _selectedTreatments.removeAt(index);
                          });
                        },
                        child: CircleAvatar(
                          radius: 12,
                          backgroundColor: AppColors.red.withOpacity(0.8),
                          child: Icon(
                            Icons.close,
                            color: AppColors.white,
                            size: 16,
                          ),
                        ),
                      ),
                      Gap(8),
                      InkWell(
                        onTap: () {
                          _showEditTreatmentDialog(index);
                        },
                        child: Icon(
                          Icons.edit_outlined,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          }),
        ],

        // Add Treatment Button
        SizedBox(
          width: double.infinity,
          child: ElevatedButton.icon(
            onPressed: _showTreatmentDialog,
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFB5E5C6),
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 0,
            ),
            icon: const Icon(Icons.add, size: 20),
            label: const Text(
              'Add Treatments',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentOptionSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Payment Option',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: AppColors.lightBlack,
          ),
        ),
        const Gap(8),
        Row(
          children: [
            _buildRadioOption('Cash'),
            const Gap(16),
            _buildRadioOption('Card'),
            const Gap(16),
            _buildRadioOption('UPI'),
          ],
        ),
      ],
    );
  }

  Widget _buildRadioOption(String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Radio<String>(
          value: value,
          groupValue: _selectedPaymentOption,
          onChanged: (String? newValue) {
            setState(() {
              _selectedPaymentOption = newValue;
            });
          },
          activeColor: AppColors.primary,
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: AppColors.lightBlack,
          ),
        ),
      ],
    );
  }

  Widget _buildTreatmentDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Treatment Date',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: AppColors.lightBlack,
          ),
        ),
        const Gap(8),
        GestureDetector(
          onTap: _selectTreatmentDate,
          child: Container(
            height: 56,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: AppColors.containerGrey,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.darkGrey),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _selectedTreatmentDate != null
                        ? DateFormat(
                            'dd/MM/yyyy',
                          ).format(_selectedTreatmentDate!)
                        : 'Select treatment date',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w400,
                      color: _selectedTreatmentDate != null
                          ? AppColors.lightBlack
                          : AppColors.grey,
                    ),
                  ),
                ),
                Icon(Icons.calendar_today, color: AppColors.primary, size: 20),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTreatmentTimeField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Treatment Time',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: AppColors.lightBlack,
          ),
        ),
        const Gap(8),
        Row(
          children: [
            Expanded(
              child: _buildTimeDropdown(
                value: _selectedHour,
                hint: 'Hour',
                items: List.generate(
                  24,
                  (index) => DropdownMenuItem<String>(
                    value: index.toString().padLeft(2, '0'),
                    child: Text(index.toString().padLeft(2, '0')),
                  ),
                ),
                onChanged: (value) {
                  setState(() {
                    _selectedHour = value;
                  });
                },
              ),
            ),
            const Gap(16),
            Expanded(
              child: _buildTimeDropdown(
                value: _selectedMinutes,
                hint: 'Minutes',
                items: ['00', '15', '30', '45']
                    .map(
                      (minute) => DropdownMenuItem<String>(
                        value: minute,
                        child: Text(minute),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedMinutes = value;
                  });
                },
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildTimeDropdown({
    required String? value,
    required String hint,
    required List<DropdownMenuItem<String>> items,
    required ValueChanged<String?> onChanged,
  }) {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.containerGrey,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.darkGrey),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          hint: Text(
            hint,
            style: TextStyle(
              color: AppColors.darkerGrey,
              fontWeight: FontWeight.w400,
              fontSize: 12,
            ),
          ),
          items: items,
          onChanged: onChanged,
          icon: Icon(Icons.keyboard_arrow_down, color: AppColors.primary),
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w400,
            color: AppColors.lightBlack,
          ),
        ),
      ),
    );
  }

  Future<void> _selectTreatmentDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedTreatmentDate ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
    );
    if (picked != null && picked != _selectedTreatmentDate) {
      setState(() {
        _selectedTreatmentDate = picked;
        _treatmentDateController.text = DateFormat('dd/MM/yyyy').format(picked);
      });
    }
  }

  void _showTreatmentDialog() {
    if (widget.treatments.isEmpty) {
      CToast.error(msg: 'No treatments available');
      return;
    }

    showDialog(
      context: context,
      builder: (context) => TreatmentSelectionDialog(
        treatments: widget.treatments,
        onSave: (treatment, maleCount, femaleCount) {
          // Check if treatment with same ID and counts already exists
          final isDuplicate = _selectedTreatments.any(
            (selection) =>
                selection.treatment.id == treatment.id &&
                selection.maleCount == maleCount &&
                selection.femaleCount == femaleCount,
          );

          if (isDuplicate) {
            CToast.warning(
              msg: 'This treatment with the same counts is already added',
            );
            return;
          }

          setState(() {
            _selectedTreatments.add(
              TreatmentSelection(
                treatment: treatment,
                maleCount: maleCount,
                femaleCount: femaleCount,
              ),
            );
          });
        },
      ),
    );
  }

  void _showEditTreatmentDialog(int index) {
    if (widget.treatments.isEmpty) {
      CToast.error(msg: 'No treatments available');
      return;
    }

    final currentSelection = _selectedTreatments[index];

    showDialog(
      context: context,
      builder: (context) => TreatmentSelectionDialog(
        treatments: widget.treatments,
        initialTreatment: currentSelection.treatment,
        initialMaleCount: currentSelection.maleCount,
        initialFemaleCount: currentSelection.femaleCount,
        onSave: (treatment, maleCount, femaleCount) {
          // Check if treatment with same ID and counts already exists (excluding current item)
          final isDuplicate = _selectedTreatments.asMap().entries.any(
            (entry) =>
                entry.key != index && // Exclude current item being edited
                entry.value.treatment.id == treatment.id &&
                entry.value.maleCount == maleCount &&
                entry.value.femaleCount == femaleCount,
          );

          if (isDuplicate) {
            CToast.warning(
              msg: 'This treatment with the same counts is already added',
            );
            return;
          }

          setState(() {
            _selectedTreatments[index] = TreatmentSelection(
              treatment: treatment,
              maleCount: maleCount,
              femaleCount: femaleCount,
            );
          });
        },
      ),
    );
  }

  Future<void> _submitForm() async {
    if (!_formKey.currentState!.validate()) return;

    // Format the selected treatment date and time
    final formattedDate = DateFormat('dd/MM/yyyy-hh:mm a').format(
      DateTime(
        _selectedTreatmentDate!.year,
        _selectedTreatmentDate!.month,
        _selectedTreatmentDate!.day,
        int.parse(_selectedHour!),
        int.parse(_selectedMinutes!),
      ),
    );

    // Ensure we have valid values
    final totalAmount = double.tryParse(_totalAmountController.text) ?? 0.0;
    final discountAmount =
        double.tryParse(_discountAmountController.text) ?? 0.0;
    final advanceAmount = double.tryParse(_advanceAmountController.text) ?? 0.0;
    final balanceAmount = totalAmount - discountAmount - advanceAmount;

    // Validate that we have positive amounts
    if (totalAmount <= 0) {
      CToast.error(msg: 'Total amount must be greater than 0');
      return;
    }

    // Validate that discount amount is not greater than total amount
    if (discountAmount > totalAmount) {
      CToast.error(msg: 'Discount amount cannot be greater than total amount');
      return;
    }

    // Validate that advance amount is not greater than total amount
    if (advanceAmount > totalAmount) {
      CToast.error(msg: 'Advance amount cannot be greater than total amount');
      return;
    }

    // Validate required fields
    if (_nameController.text.trim().isEmpty) {
      CToast.error(msg: 'Name is required');
      return;
    }

    if (_selectedBranchId == null) {
      CToast.error(msg: 'Please select a branch');
      return;
    }

    if (_selectedTreatments.isEmpty) {
      CToast.error(msg: 'Please add at least one treatment');
      return;
    }

    if (_selectedPaymentOption == null) {
      CToast.error(msg: 'Please select a payment option');
      return;
    }

    if (_selectedTreatmentDate == null) {
      CToast.error(msg: 'Please select a treatment date');
      return;
    }

    if (_selectedHour == null || _selectedMinutes == null) {
      CToast.error(msg: 'Please select treatment time');
      return;
    }

    // Calculate total male and female counts from all treatments
    final totalMaleCount = _selectedTreatments.fold<int>(
      0,
      (sum, treatment) => sum + treatment.maleCount,
    );
    final totalFemaleCount = _selectedTreatments.fold<int>(
      0,
      (sum, treatment) => sum + treatment.femaleCount,
    );

    // Build treatment ID lists according to API specification
    // All selected treatments go in all three lists
    final allTreatmentIds = _selectedTreatments
        .map((t) => int.tryParse(t.treatment.id.toString()) ?? 0)
        .toList();

    // For male and female, send all treatment IDs regardless of count
    // This prevents empty string issues with the API
    final maleTreatmentIds = allTreatmentIds;
    final femaleTreatmentIds = allTreatmentIds;

    final request = PatientUpdateRequest(
      name: _nameController.text.trim(),
      user: _executiveController.text.trim().isEmpty
          ? 'N/A'
          : _executiveController.text.trim(),
      payment: _selectedPaymentOption!,
      phone: _phoneController.text.trim().isEmpty
          ? 'N/A'
          : _phoneController.text.trim(),
      address: _addressController.text.trim().isEmpty
          ? 'N/A'
          : _addressController.text.trim(),
      totalAmount: totalAmount,
      discountAmount: discountAmount,
      advanceAmount: advanceAmount,
      balanceAmount: balanceAmount,
      dateAndTime: formattedDate,
      branchId: _selectedBranchId!,
      treatmentIds: allTreatmentIds,
      maleTreatmentIds: maleTreatmentIds,
      femaleTreatmentIds: femaleTreatmentIds,
      maleCount: totalMaleCount,
      femaleCount: totalFemaleCount,
    );

    final success = await context.read<PatientProvider>().registerPatient(
      request,
    );

    if (success && mounted) {
      // Generate PDF
      await PdfGenerator.generatePatientPDF(request);

      // Show success message
      CToast.success(msg: 'Patient registered successfully!');

      // Navigate back
      EasyNavigator.pop(context: context);
    } else if (mounted) {
      log(
        'Registration failed: ${context.read<PatientProvider>().errorMessage}',
      );
      CToast.error(
        msg:
            context.read<PatientProvider>().errorMessage ??
            'Registration failed',
      );
    }
  }
}
