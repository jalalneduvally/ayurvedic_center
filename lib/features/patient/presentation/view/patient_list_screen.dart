import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../../../../general/services/easy_navigator.dart';
import '../../../../general/utils/app_colors.dart';
import '../../../../general/widgets/custom_loading.dart';
import '../../../../general/widgets/custom_material_button.dart';
import '../../../login/presentation/provider/login_provider.dart';
import '../../../login/presentation/view/login_screen.dart';
import '../../data/patient_model.dart';
import '../provider/patient_provider.dart';
import 'booking_details_screen.dart';
import 'register_patient_screen.dart';
import 'widgets/patient_card.dart';

class PatientListScreen extends StatefulWidget {
  const PatientListScreen({super.key});

  @override
  State<PatientListScreen> createState() => _PatientListScreenState();
}

class _PatientListScreenState extends State<PatientListScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PatientProvider>().loadPatients();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Patients'),

        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _handleLogout(context),
          ),
        ],
      ),
      body: Consumer<PatientProvider>(
        builder: (context, patientProvider, child) {
          if (patientProvider.isLoading && patientProvider.patients.isEmpty) {
            return const CustomLoading(message: 'Loading patients...');
          }

          if (patientProvider.errorMessage != null) {
            return _buildErrorState(context, patientProvider);
          }

          return Column(
            children: [
              // Search and Sort Section
              Container(
                padding: const EdgeInsets.all(16),
                color: Colors.grey[50],
                child: Column(
                  children: [
                    // Search Section
                    Column(
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(color: Colors.grey[300]!),
                                ),
                                child: TextField(
                                  controller: _searchController,
                                  decoration: const InputDecoration(
                                    hintText: 'Search for patients',
                                    prefixIcon: Icon(
                                      Icons.search,
                                      color: Colors.grey,
                                    ),
                                    border: InputBorder.none,
                                    contentPadding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                  ),
                                  onChanged: _onSearchChanged,
                                ),
                              ),
                            ),
                            const Gap(12),
                            CustomMaterialButton(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 0,
                              ),
                              text: 'Search',
                              onPressed: () {
                                _onSearchChanged(_searchController.text);
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                    const Gap(16),
                    // Date Filter Section
                    Row(
                      children: [
                        const Text(
                          'Sort by:',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const Gap(12),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => _selectDate(context),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 8,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: patientProvider.selectedDate != null
                                      ? AppColors.primary
                                      : Colors.grey[300]!,
                                  width: patientProvider.selectedDate != null
                                      ? 2
                                      : 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.calendar_today,
                                    size: 16,
                                    color: patientProvider.selectedDate != null
                                        ? AppColors.primary
                                        : Colors.grey,
                                  ),
                                  const Gap(8),
                                  Expanded(
                                    child: Text(
                                      patientProvider.selectedDate != null
                                          ? '${patientProvider.selectedDate!.day}/${patientProvider.selectedDate!.month}/${patientProvider.selectedDate!.year}'
                                          : 'Select Date',
                                      style: TextStyle(
                                        color:
                                            patientProvider.selectedDate != null
                                            ? Colors.black
                                            : Colors.grey[600],
                                        fontWeight:
                                            patientProvider.selectedDate != null
                                            ? FontWeight.w500
                                            : FontWeight.normal,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const Gap(8),
                        // Sort order toggle button
                        GestureDetector(
                          onTap: () {
                            patientProvider.toggleSortOrder();
                          },
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: AppColors.primary,
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Icon(
                              patientProvider.isAscending
                                  ? Icons.arrow_upward
                                  : Icons.arrow_downward,
                              color: Colors.white,
                              size: 16,
                            ),
                          ),
                        ),
                        // Show clear button when date is selected
                        if (patientProvider.selectedDate != null) const Gap(8),
                        if (patientProvider.selectedDate != null)
                          GestureDetector(
                            onTap: () => _clearDateFilter(),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.red[100],
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: const Icon(
                                Icons.clear,
                                color: Colors.red,
                                size: 16,
                              ),
                            ),
                          ),
                      ],
                    ),
                    // Active Filters Indicator
                    if (patientProvider.searchQuery.isNotEmpty ||
                        patientProvider.selectedDate != null)
                      Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(
                                  Icons.filter_alt,
                                  size: 16,
                                  color: Colors.blue,
                                ),
                                const Gap(8),
                                Text(
                                  'Active filters:',
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey[700],
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ],
                            ),
                            const Gap(8),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                if (patientProvider.searchQuery.isNotEmpty)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.blue[100],
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      'Search: "${patientProvider.searchQuery.length > 20 ? '${patientProvider.searchQuery.substring(0, 20)}...' : patientProvider.searchQuery}"',
                                      style: const TextStyle(
                                        fontSize: 12,
                                        color: Colors.blue,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                if (patientProvider.selectedDate != null)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.primary.withOpacity(0.1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      'Date: ${patientProvider.selectedDate!.day}/${patientProvider.selectedDate!.month}/${patientProvider.selectedDate!.year}',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: AppColors.primary,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                GestureDetector(
                                  onTap: () => _clearAllFilters(),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.red[100],
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: const Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
                                          Icons.clear_all,
                                          size: 14,
                                          color: Colors.red,
                                        ),
                                        Gap(4),
                                        Text(
                                          'Clear All',
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.red,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              // Patient List
              Expanded(
                child: patientProvider.patients.isEmpty
                    ? _buildNoSearchResults(context)
                    : RefreshIndicator(
                        onRefresh: () => patientProvider.loadPatients(),
                        child: ListView.builder(
                          padding: const EdgeInsets.all(16),
                          itemCount: patientProvider.patients.length,
                          itemBuilder: (context, index) {
                            final patient = patientProvider.patients[index];
                            return Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: PatientCard(
                                patient: patient,
                                index: index,
                                onViewDetails: () =>
                                    _navigateToBookingDetails(context, patient),
                              ),
                            );
                          },
                        ),
                      ),
              ),
            ],
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: CustomMaterialButton(
          text: 'Register Now',

          onPressed: () {
            _navigateToRegisterPatient(context);
          },
        ),
      ),
    );
  }

  Widget _buildNoSearchResults(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
            const Gap(16),
            Text(
              'No patients found',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const Gap(8),
            Text(
              'Try searching with different keywords',
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
            ),
            const Gap(24),
            CustomMaterialButton(
              text: 'Clear Search',
              onPressed: () {
                _searchController.clear();
                context.read<PatientProvider>().clearSearch();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(
    BuildContext context,
    PatientProvider patientProvider,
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
              'Error loading patients',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const Gap(8),
            Text(
              patientProvider.errorMessage!,
              textAlign: TextAlign.center,
              style: Theme.of(
                context,
              ).textTheme.bodyMedium?.copyWith(color: Colors.grey[600]),
            ),
            const Gap(24),
            CustomMaterialButton(
              text: 'Retry',
              onPressed: () => patientProvider.loadPatients(),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToRegisterPatient(BuildContext context) {
    EasyNavigator.push(context: context, page: const RegisterPatientScreen());
  }

  void _navigateToBookingDetails(BuildContext context, Patient patient) {
    EasyNavigator.push(
      context: context,
      page: BookingDetailsScreen(patient: patient),
    );
  }

  void _handleLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              context.read<LoginProvider>().logout();
              EasyNavigator.pushReplacement(
                context: context,
                page: const LoginScreen(),
              );
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final patientProvider = context.read<PatientProvider>();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: patientProvider.selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      patientProvider.setDateFilter(picked);
    }
  }

  void _clearDateFilter() {
    context.read<PatientProvider>().clearDateFilter();
  }

  void _clearAllFilters() {
    _searchController.clear();
    context.read<PatientProvider>().clearAllFilters();
  }

  void _onSearchChanged(String value) {
    context.read<PatientProvider>().searchPatients(value);
  }
}
