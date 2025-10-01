# Treatment Selection Dialog

This directory contains a beautiful treatment selection dialog that matches the design requirements.

## Files Created

1. **treatment_selection_dialog.dart** - The main dialog widget
2. **treatment_list_screen.dart** - A full screen demonstrating the dialog
3. **example_usage.dart** - Usage examples

## Features

- ✅ Beautiful Material Design dialog
- ✅ Treatment dropdown selection
- ✅ Male/Female patient counters with +/- buttons
- ✅ Form validation (ensures treatment selected and at least 1 patient added)
- ✅ Consistent with app's color scheme
- ✅ Responsive design

## How to Use

### Option 1: Navigate to Treatment List Screen

```dart
import 'package:ayurvedic_centre/features/treatment/presentation/view/treatment_list_screen.dart';
import 'package:ayurvedic_centre/general/services/easy_navigator.dart';

// From any screen
ElevatedButton(
  onPressed: () {
    EasyNavigator.push(
      context: context,
      page: const TreatmentListScreen(),
    );
  },
  child: const Text('Open Treatments'),
)
```

### Option 2: Show Dialog Directly

```dart
import 'package:provider/provider.dart';
import 'package:ayurvedic_centre/features/treatment/presentation/provider/treatment_provider.dart';
import 'package:ayurvedic_centre/features/treatment/presentation/view/widgets/treatment_selection_dialog.dart';

// Show the dialog
void showTreatmentDialog(BuildContext context) {
  final provider = context.read<TreatmentProvider>();
  
  // Load treatments if not already loaded
  if (provider.treatments.isEmpty) {
    provider.loadTreatments();
  }
  
  showDialog(
    context: context,
    builder: (context) => TreatmentSelectionDialog(
      treatments: provider.treatments,
      onSave: (treatment, maleCount, femaleCount) {
        // Handle the saved data
        print('Treatment: ${treatment.name}');
        print('Male: $maleCount, Female: $femaleCount');
      },
    ),
  );
}
```

## Dialog Components

### 1. Treatment Dropdown
- Displays all available treatments from the API
- Green checkmark icon when a treatment is selected
- Placeholder text: "Choose preferred treatment"

### 2. Patient Counters
- **Male Counter**: Green circular buttons for increment/decrement
- **Female Counter**: Green circular buttons for increment/decrement
- Display current count in a bordered white box
- Minimum count: 0

### 3. Save Button
- Full-width green button
- Validates that:
  - A treatment is selected
  - At least one patient (male or female) is added
- Shows error snackbar if validation fails
- Calls onSave callback and closes dialog on success

## Customization

You can customize the dialog by modifying the parameters:

```dart
TreatmentSelectionDialog(
  treatments: treatmentList,  // List of Treatment objects
  onSave: (treatment, maleCount, femaleCount) {
    // Your custom save logic
  },
)
```

## Integration with Patient Registration

If you want to integrate this with the patient registration form, you can store the selected treatment data and use it when creating patient records.

Example:
```dart
class PatientData {
  final Treatment treatment;
  final int malePatients;
  final int femalePatients;
  
  PatientData({
    required this.treatment,
    required this.malePatients,
    required this.femalePatients,
  });
}

// In your onSave callback
onSave: (treatment, maleCount, femaleCount) {
  final data = PatientData(
    treatment: treatment,
    malePatients: maleCount,
    femalePatients: femaleCount,
  );
  // Store or process this data
}
```

## Design Specifications

- **Colors**: Uses AppColors from `lib/general/utils/app_colors.dart`
  - Primary green: `#006837`
  - Light green background for add button: `#B5E5C6`
  - Container grey: `#F3F3F3`
  
- **Typography**: Uses Poppins font family (defined in app theme)

- **Spacing**: Consistent gap spacing using the `gap` package

- **Border Radius**: 
  - Dialog: 20px
  - Buttons: 12px
  - Counters: Circular

## Screenshots Reference

The design matches the provided screenshots with:
1. "Choose Treatment" dropdown
2. "Add Patients" section with Male/Female counters
3. Green "Save" button
4. "Add Treatments" button on list screen

---

**Note**: The TreatmentProvider is already configured in main.dart, so the dialog will automatically have access to the treatment data from the API.

