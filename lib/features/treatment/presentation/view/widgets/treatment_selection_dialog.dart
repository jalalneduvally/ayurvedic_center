import 'package:ayurvedic_centre/general/services/custom_toast.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../../general/utils/app_colors.dart';
import '../../../data/treatment_model.dart';

class TreatmentSelectionDialog extends StatefulWidget {
  final List<Treatment> treatments;
  final Function(Treatment selectedTreatment, int maleCount, int femaleCount)?
  onSave;
  final Treatment? initialTreatment;
  final int? initialMaleCount;
  final int? initialFemaleCount;

  const TreatmentSelectionDialog({
    super.key,
    required this.treatments,
    this.onSave,
    this.initialTreatment,
    this.initialMaleCount,
    this.initialFemaleCount,
  });

  @override
  State<TreatmentSelectionDialog> createState() =>
      _TreatmentSelectionDialogState();
}

class _TreatmentSelectionDialogState extends State<TreatmentSelectionDialog> {
  Treatment? _selectedTreatment;
  int _maleCount = 0;
  int _femaleCount = 0;

  @override
  void initState() {
    super.initState();
    // Pre-populate with initial values if editing
    _selectedTreatment = widget.initialTreatment;
    _maleCount = widget.initialMaleCount ?? 0;
    _femaleCount = widget.initialFemaleCount ?? 0;
  }

  void _incrementMale() {
    setState(() {
      _maleCount++;
    });
  }

  void _decrementMale() {
    if (_maleCount > 0) {
      setState(() {
        _maleCount--;
      });
    }
  }

  void _incrementFemale() {
    setState(() {
      _femaleCount++;
    });
  }

  void _decrementFemale() {
    if (_femaleCount > 0) {
      setState(() {
        _femaleCount--;
      });
    }
  }

  void _handleSave() {
    if (_selectedTreatment != null && (_maleCount > 0 || _femaleCount > 0)) {
      widget.onSave?.call(_selectedTreatment!, _maleCount, _femaleCount);
      Navigator.pop(context);
    } else {
      CToast.error(
        msg: 'Please select a treatment and add at least one patient',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Title
            Text(
              'Choose Treatment',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w400,
                color: AppColors.lightBlack,
              ),
            ),
            const Gap(16),

            // Treatment Dropdown
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: AppColors.containerGrey,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: AppColors.grey, width: 1),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<Treatment>(
                  isExpanded: true,
                  hint: Text(
                    'Choose preferred treatment',
                    style: TextStyle(
                      color: Colors.grey.shade500,
                      fontSize: 14,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  value: _selectedTreatment,
                  icon: Icon(
                    Icons.keyboard_arrow_down,
                    color: AppColors.primary,
                    size: 24,
                  ),
                  items: widget.treatments.map((Treatment treatment) {
                    return DropdownMenuItem<Treatment>(
                      value: treatment,
                      child: Text(
                        treatment.name,
                        style: TextStyle(
                          fontSize: 14,
                          color: AppColors.lightBlack,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (Treatment? newValue) {
                    setState(() {
                      _selectedTreatment = newValue;
                    });
                  },
                ),
              ),
            ),
            const Gap(20),

            // Add Patients Section
            Text(
              'Add Patients',
              style: TextStyle(fontSize: 16, color: AppColors.lightBlack),
            ),
            const Gap(12),

            // Male Counter
            _buildPatientCounter(
              label: 'Male',
              count: _maleCount,
              onIncrement: _incrementMale,
              onDecrement: _decrementMale,
            ),
            const Gap(12),

            // Female Counter
            _buildPatientCounter(
              label: 'Female',
              count: _femaleCount,
              onIncrement: _incrementFemale,
              onDecrement: _decrementFemale,
            ),
            const Gap(20),

            // Save Button
            ElevatedButton(
              onPressed: _handleSave,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Save',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPatientCounter({
    required String label,
    required int count,
    required VoidCallback onIncrement,
    required VoidCallback onDecrement,
  }) {
    return Row(
      children: [
        // Label Container
        Expanded(
          flex: 2,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.containerGrey,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.grey, width: 1),
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 14,
                color: AppColors.lightBlack,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
        ),
        const Gap(10),

        // Decrement Button
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            onPressed: onDecrement,
            icon: const Icon(Icons.remove, color: Colors.white, size: 24),
            padding: EdgeInsets.zero,
          ),
        ),
        const Gap(5),

        // Count Display
        Container(
          width: 48,
          height: 44,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(6),
            border: Border.all(
              color: AppColors.black.withOpacity(0.4),
              width: 1,
            ),
          ),
          alignment: Alignment.center,
          child: Text(
            count.toString(),
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: AppColors.lightBlack,
            ),
          ),
        ),
        const Gap(5),

        // Increment Button
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            onPressed: onIncrement,
            icon: const Icon(Icons.add, color: Colors.white, size: 24),
            padding: EdgeInsets.zero,
          ),
        ),
      ],
    );
  }
}
