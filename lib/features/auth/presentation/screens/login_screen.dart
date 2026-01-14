import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:apartment_go/core/bloc/global_cubit/global_cubit.dart';
import 'package:apartment_go/core/localization/app_localizations.dart';
import '../../../../core/style/app_colors.dart';
import '../cubit/user_cubit.dart';
import '../cubit/user_state.dart';
import 'package:apartment_go/core/widgets/custom_button.dart';
import 'package:apartment_go/core/widgets/custom_text_field.dart';
import 'register_screen.dart';
import 'waiting_screen.dart';
// === هام جداً: استدعاء شاشة الرئيسية الجديدة ===
import '../../../home/presentation/screens/main_screen.dart'; 

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isOtpSent = false;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UserCubit, UserState>(
      listener: (context, state) {
        if (state is SendOtpSuccess) {
          setState(() => isOtpSent = true);
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.message), backgroundColor: Colors.green));
        } else if (state is SendOtpFailure) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.errMessage), backgroundColor: Colors.red));
        } else if (state is LoginSuccess) {
           ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.tr('welcome_back')), backgroundColor: Colors.green));
           
           // === التعديل هنا: الانتقال للرئيسية وحذف كل الشاشات السابقة ===
           Navigator.pushAndRemoveUntil(
             context,
             MaterialPageRoute(builder: (_) => const MainScreen()),
             (route) => false,
           );
           
        } else if (state is AuthPending) {
          Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const WaitingApprovalScreen()));
        } else if (state is LoginFailure) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(state.errMessage), backgroundColor: Colors.red));
        }
      },
      builder: (context, state) {
         final cubit = UserCubit.get(context);
         final globalCubit = GlobalCubit.get(context);
         // ... (باقي كود الواجهة كما هو دون تغيير) ...
         // سأعيد كتابة الجزء المهم فقط اختصاراً للمساحة، لكن تأكد من نسخ باقي الـ UI من الملف السابق
         return Scaffold(
          // ... (App Bar and Body from previous file)
          appBar: AppBar(
             // ...
             actions: [
               _buildAppBarAction(
                 context,
                 icon: Icons.language,
                 label: globalCubit.state.locale.languageCode == 'ar' ? 'English' : 'العربية',
                 onTap: () => globalCubit.switchLang(globalCubit.state.locale.languageCode == 'ar' ? 'en' : 'ar'),
               ),
               _buildAppBarAction(
                 context,
                 icon: globalCubit.state.isDark ? Icons.light_mode : Icons.dark_mode,
                 label: globalCubit.state.isDark ? 'Light' : 'Dark',
                 onTap: () => globalCubit.switchTheme(),
               ),
               const SizedBox(width: 10),
             ],
          ),
          body: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20.0),
              child: Form(
                key: cubit.signInFormKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ... (الشعار والنصوص)
                     Center(
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.primary.withOpacity(0.1)),
                            child: const Icon(Icons.apartment_rounded, size: 60, color: AppColors.primary),
                          ),
                          const SizedBox(height: 20),
                          Text(context.tr('login'), style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold, color: AppColors.primary)),
                          const SizedBox(height: 5),
                          Text(context.tr('welcome_back'), style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.grey)),
                        ],
                      ),
                    ),
                    const SizedBox(height: 40),
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: CustomTextField(
                        controller: cubit.phoneController,
                        label: context.tr('phone_number'),
                        isPhone: true,
                        type: TextInputType.phone,
                        validator: (value) => value!.isEmpty ? context.tr('required_field') : null,
                      ),
                    ),
                    const SizedBox(height: 20),
                    AnimatedOpacity(
                      duration: const Duration(milliseconds: 500),
                      opacity: isOtpSent ? 1.0 : 0.0,
                      child: isOtpSent
                          ? Directionality(
                            textDirection: TextDirection.ltr,
                            child: CustomTextField(
                                controller: cubit.otpController,
                                label: context.tr('otp_code'),
                                prefixIcon: Icons.lock_outline,
                                type: TextInputType.number,
                                validator: (value) => (isOtpSent && value!.isEmpty) ? context.tr('required_field') : null,
                              ),
                          )
                          : const SizedBox(),
                    ),
                    const SizedBox(height: 30),
                    CustomButton(
                      text: isOtpSent ? context.tr('verify') : context.tr('send_otp'),
                      isLoading: state is SendOtpLoading || state is LoginLoading,
                      onPressed: () {
                        if (cubit.signInFormKey.currentState!.validate()) {
                          if (isOtpSent) {
                            cubit.verifyOtpAndLogin();
                          } else {
                            cubit.sendOtp();
                          }
                        }
                      },
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(context.tr('create_account_desc').split(' ').take(2).join(' ')), 
                        TextButton(
                          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const RegisterScreen())),
                          child: Text(context.tr('register'), style: const TextStyle(fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
         );
      },
    );
  }
  
  Widget _buildAppBarAction(BuildContext context, {required IconData icon, required String label, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: AppColors.primary, size: 24),
            const SizedBox(height: 2),
            Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}
