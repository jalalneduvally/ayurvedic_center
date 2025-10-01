import 'dart:developer';

import 'package:ayurvedic_centre/features/login/presentation/provider/login_provider.dart';
import 'package:ayurvedic_centre/general/services/easy_navigator.dart';
import 'package:ayurvedic_centre/general/widgets/custom_textfield.dart';
import 'package:flutter/material.dart';
import 'package:form_validator/form_validator.dart';
import 'package:gap/gap.dart';
import 'package:provider/provider.dart';

import '../../../../../features/patient/presentation/view/patient_list_screen.dart';
import '../../../../../general/widgets/custom_material_button.dart';

class LoginForm extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController usernameController;
  final TextEditingController passwordController;

  const LoginForm({
    super.key,
    required this.formKey,
    required this.usernameController,
    required this.passwordController,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<LoginProvider>(
      builder: (context, loginProvider, child) {
        return Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Username Field
              CustomTextField(
                controller: usernameController,
                hinText: 'Enter your username',
                aboveText: 'Username',
                validator: ValidationBuilder().required().build(),
                enabled: !loginProvider.isLoading,
              ),

              const Gap(16),
              CustomTextField(
                controller: passwordController,
                hinText: 'Enter your password',
                aboveText: 'Password',
                validator: ValidationBuilder().required().build(),
                enabled: !loginProvider.isLoading,
                // obscureText: true,
                // obscuringCharacter: '*',
                // maxLines: 1,
                // keyboardType: TextInputType.visiblePassword,
              ),

              // Password Field
              // TextFormField(
              //   controller: passwordController,
              //   obscureText: true,
              //   decoration: InputDecoration(
              //     border: OutlineInputBorder(
              //       borderRadius: BorderRadius.circular(12),
              //       borderSide: BorderSide(color: Colors.grey[300]!),
              //     ),
              //     filled: true,
              //     fillColor: Colors.grey[100],
              //   ),
              //   validator: ValidationBuilder().required().build(),
              //   enabled: !loginProvider.isLoading,
              // ),
              const Gap(54),

              // Error Message
              if (loginProvider.errorMessage != null) ...[
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.red[50],
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.red[200]!),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.error, color: Colors.red[600], size: 20),
                      const Gap(8),
                      Expanded(
                        child: Text(
                          loginProvider.errorMessage!,
                          style: TextStyle(color: Colors.red[600]),
                        ),
                      ),
                    ],
                  ),
                ),
                const Gap(16),
              ],

              // Login Button
              CustomMaterialButton(
                text: 'Login',
                onPressed: loginProvider.isLoading
                    ? null
                    : () => _handleLogin(context, loginProvider),
                isLoading: loginProvider.isLoading,
              ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _handleLogin(
    BuildContext context,
    LoginProvider loginProvider,
  ) async {
    if (formKey.currentState!.validate()) {
      final success = await loginProvider.login(
        usernameController.text.trim(),
        passwordController.text.trim(),
      );
      log('success: $success');

      if (success && context.mounted) {
        EasyNavigator.pushReplacement(
          context: context,
          page: const PatientListScreen(),
        );
      }
    }
  }
}
