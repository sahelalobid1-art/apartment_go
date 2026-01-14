import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:apartment_go/core/localization/app_localizations.dart';
import '../../../../core/style/app_colors.dart';
import '../cubit/user_cubit.dart';
import '../cubit/user_state.dart';
import 'package:apartment_go/core/widgets/custom_button.dart';
import 'package:apartment_go/core/widgets/custom_text_field.dart';
import 'waiting_screen.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserCubit, UserState>(
      listener: (context, state) {
        if (state is AuthPending) {
           Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const WaitingApprovalScreen()));
        } else if (state is RegisterFailure) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.errMessage), backgroundColor: Colors.red));
        }
      },
      builder: (context, state) {
        final cubit = UserCubit.get(context);

        return Scaffold(
          appBar: AppBar(
            title: Text(context.tr('register')),
            centerTitle: true,
            // لا يوجد actions هنا (لأنها حصرية للـ Login)
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.all(20.0),
            child: Form(
              key: cubit.signUpFormKey,
              child: Column(
                children: [
                  GestureDetector(
                    onTap: () => cubit.pickImage(isProfileImage: true),
                    child: Stack(
                      children: [
                        CircleAvatar(
                          radius: 55,
                          backgroundColor: Colors.grey[200],
                          backgroundImage: cubit.profileImage != null ? FileImage(cubit.profileImage!) : null,
                          child: cubit.profileImage == null ? Icon(Icons.person, size: 60, color: Colors.grey[400]) : null,
                        ),
                        const Positioned(bottom: 0, right: 0, child: Icon(Icons.camera_alt, color: AppColors.primary)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),

                  Row(children: [
                    Expanded(child: CustomTextField(controller: cubit.firstNameController, label: context.tr('first_name'), prefixIcon: Icons.person_outline, validator: (v) => v!.isEmpty ? context.tr('required_field') : null)),
                    const SizedBox(width: 15),
                    Expanded(child: CustomTextField(controller: cubit.lastNameController, label: context.tr('last_name'), prefixIcon: Icons.person_outline, validator: (v) => v!.isEmpty ? context.tr('required_field') : null)),
                  ]),
                  const SizedBox(height: 20),

                  Align(alignment: AlignmentDirectional.centerStart, child: Text(context.tr('select_user_type'), style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold))),
                  const SizedBox(height: 10),
                  
                  Row(children: [
                    _buildUserTypeCard(context, cubit, 'tenant', context.tr('tenant'), Icons.person),
                    const SizedBox(width: 15),
                    _buildUserTypeCard(context, cubit, 'owner', context.tr('owner'), Icons.home_work),
                  ]),
                  const SizedBox(height: 20),

                  // حقل الهاتف مع العلم + إجبار LTR
                  Directionality(
                    textDirection: TextDirection.ltr,
                    child: CustomTextField(
                      controller: cubit.phoneController,
                      label: context.tr('phone_number'),
                      isPhone: true, // يظهر العلم
                      type: TextInputType.phone, // لوحة أرقام
                      validator: (v) => v!.isEmpty ? context.tr('required_field') : null,
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  CustomTextField(
                    controller: cubit.birthDateController,
                    label: "YYYY-MM-DD",
                    prefixIcon: Icons.calendar_today,
                    type: TextInputType.datetime,
                    validator: (v) => v!.isEmpty ? context.tr('required_field') : null,
                  ),
                  const SizedBox(height: 20),

                  InkWell(
                    onTap: () => cubit.pickImage(isProfileImage: false),
                    child: Container(
                      height: 140,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: Colors.grey[50],
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey[300]!, style: BorderStyle.solid),
                      ),
                      child: cubit.idImage != null
                          ? ClipRRect(borderRadius: BorderRadius.circular(12), child: Image.file(cubit.idImage!, fit: BoxFit.cover, width: double.infinity))
                          : Column(mainAxisAlignment: MainAxisAlignment.center, children: [const Icon(Icons.credit_card, size: 40, color: Colors.grey), const SizedBox(height: 8), Text("Upload ID Image", style: TextStyle(color: Colors.grey[600]))]),
                    ),
                  ),
                  const SizedBox(height: 40),

                  CustomButton(
                    text: context.tr('register'),
                    isLoading: state is RegisterLoading,
                    onPressed: () {
                       if (cubit.signUpFormKey.currentState!.validate()) {
                          if (cubit.profileImage == null || cubit.idImage == null) {
                             ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text("Images Required")));
                             return;
                          }
                          cubit.register();
                       }
                    },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildUserTypeCard(BuildContext context, UserCubit cubit, String type, String label, IconData icon) {
    bool isSelected = cubit.userType == type;
    return Expanded(
      child: GestureDetector(
        onTap: () => cubit.changeUserType(type),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          padding: const EdgeInsets.symmetric(vertical: 15),
          decoration: BoxDecoration(
            color: isSelected ? AppColors.primary : Theme.of(context).cardColor,
            border: Border.all(color: isSelected ? AppColors.primary : Colors.grey[300]!, width: 1.5),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(icon, color: isSelected ? Colors.white : Colors.grey[600]),
              const SizedBox(height: 8),
              Text(label, style: TextStyle(color: isSelected ? Colors.white : Colors.grey[600], fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
