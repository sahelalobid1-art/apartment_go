import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/bloc/global_cubit/global_cubit.dart';
import '../../../../../core/database/cache/cache_helper.dart';
import '../../../../../core/localization/app_localizations.dart';
import '../../../../../core/style/app_colors.dart';
import '../cubit/profile_cubit.dart';
import '../cubit/profile_state.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ProfileCubit.get(context).getProfile();
    });
  }

  @override
  Widget build(BuildContext context) {
    final globalCubit = GlobalCubit.get(context);
    final isDark = globalCubit.state.isDark;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('profile')),
        centerTitle: true,
        automaticallyImplyLeading: false,
      ),
      body: BlocBuilder<ProfileCubit, ProfileState>(
        builder: (context, state) {
          if (state.profileState == ProfileRequestState.loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state.profileState == ProfileRequestState.error) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 60, color: Colors.grey),
                  const SizedBox(height: 20),
                  Text(state.message),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => ProfileCubit.get(context).getProfile(),
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                    child: Text(context.tr('retry'), style: const TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            );
          }

          final user = state.user;
          if (user == null) {
            return Center(child: Text(context.tr('error_occurred')));
          }

          return SingleChildScrollView(
            child: Column(
              children: [
                // Header with Profile Picture
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 30),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        AppColors.primary,
                        AppColors.primary.withOpacity(0.7),
                      ],
                    ),
                  ),
                  child: Column(
                    children: [
                      Stack(
                        children: [
                          CircleAvatar(
                            radius: 60,
                            backgroundColor: Colors.white,
                            child: user.profileImage != null
                                ? ClipOval(
                                    child: Image.network(
                                      user.profileImage!,
                                      width: 110,
                                      height: 110,
                                      fit: BoxFit.cover,
                                      errorBuilder: (context, error, stackTrace) {
                                        return const Icon(Icons.person, size: 60, color: AppColors.primary);
                                      },
                                    ),
                                  )
                                : const Icon(Icons.person, size: 60, color: AppColors.primary),
                          ),
                          Positioned(
                            bottom: 0,
                            right: 0,
                            child: GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => BlocProvider.value(
                                      value: ProfileCubit.get(context),
                                      child: const EditProfileScreen(),
                                    ),
                                  ),
                                );
                              },
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(Icons.edit, size: 20, color: AppColors.primary),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      Text(
                        '${user.firstName} ${user.lastName}',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        user.phone ?? context.tr('not_available'),
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          context.tr(user.userType ?? 'unknown'),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Personal Info Section
                _buildSection(
                  context,
                  context.tr('personal_info'),
                  [
                    _buildListTile(
                      context,
                      Icons.person_outline,
                      context.tr('first_name'),
                      user.firstName ?? '',
                    ),
                    _buildListTile(
                      context,
                      Icons.person_outline,
                      context.tr('last_name'),
                      user.lastName ?? '',
                    ),
                    _buildListTile(
                      context,
                      Icons.phone_outlined,
                      context.tr('phone_number'),
                      user.phone ?? '',
                    ),
                    _buildListTile(
                      context,
                      Icons.badge_outlined,
                      context.tr('account_type'),
                      context.tr(user.userType ?? 'unknown'),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                // Settings Section
                _buildSection(
                  context,
                  context.tr('settings'),
                  [
                    BlocBuilder<GlobalCubit, GlobalState>(
                      builder: (context, globalState) {
                        return ListTile(
                          leading: const Icon(Icons.language, color: AppColors.primary),
                          title: Text(context.tr('language')),
                          trailing: DropdownButton<String>(
                            value: globalState.locale.languageCode,
                            underline: const SizedBox(),
                            items: [
                              DropdownMenuItem(
                                value: 'ar',
                                child: Text(context.tr('arabic')),
                              ),
                              DropdownMenuItem(
                                value: 'en',
                                child: Text(context.tr('english')),
                              ),
                            ],
                            onChanged: (value) {
                              if (value != null) {
                                globalCubit.switchLang(value);
                              }
                            },),
                    );
                  },
                ),
                BlocBuilder<GlobalCubit, GlobalState>(
                  builder: (context, globalState) {
                    return SwitchListTile(
                      secondary: Icon(
                        globalState.isDark ? Icons.dark_mode : Icons.light_mode,
                        color: AppColors.primary,
                      ),
                      title: Text(context.tr('theme')),
                      subtitle: Text(
                        globalState.isDark ? context.tr('dark_mode') : context.tr('light_mode'),
                      ),
                      value: globalState.isDark,
                      activeColor: AppColors.primary,
                      onChanged: (value) {
                        globalCubit.switchTheme();
                      },
                    );
                  },
                ),
              ],
            ),

            const SizedBox(height: 10),

            // App Info Section
            _buildSection(
              context,
              context.tr('about'),
              [
                _buildActionTile(
                  context,
                  Icons.info_outline,
                  context.tr('about'),
                  () {},
                ),
                _buildActionTile(
                  context,
                  Icons.privacy_tip_outlined,
                  context.tr('privacy_policy'),
                  () {},
                ),
                _buildActionTile(
                  context,
                  Icons.description_outlined,
                  context.tr('terms_conditions'),
                  () {},
                ),
                _buildActionTile(
                  context,
                  Icons.help_outline,
                  context.tr('help_support'),
                  () {},
                ),
                _buildListTile(
                  context,
                  Icons.info,
                  context.tr('version'),
                  '1.0.0',
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Logout Button
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () => _showLogoutDialog(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  icon: const Icon(Icons.logout, color: Colors.white),
                  label: Text(
                    context.tr('logout'),
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      );
    },
  ),
);}
Widget _buildSection(BuildContext context, String title, List<Widget> children) {
return Container(
margin: const EdgeInsets.symmetric(horizontal: 15),
decoration: BoxDecoration(
color: Theme.of(context).cardColor,
borderRadius: BorderRadius.circular(15),
boxShadow: [
BoxShadow(
color: Colors.grey.withOpacity(0.1),
blurRadius: 10,
offset: const Offset(0, 3),
),
],
),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
Padding(
padding: const EdgeInsets.all(15),
child: Text(
title,
style: const TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
),
),
),
const Divider(height: 1),
...children,
],
),
);
}
Widget _buildListTile(BuildContext context, IconData icon, String title, String subtitle) {
return ListTile(
leading: Icon(icon, color: AppColors.primary),
title: Text(title),
subtitle: Text(subtitle),
);
}
Widget _buildActionTile(BuildContext context, IconData icon, String title, VoidCallback onTap) {
return ListTile(
leading: Icon(icon, color: AppColors.primary),
title: Text(title),
trailing: const Icon(Icons.arrow_forward_ios, size: 16),
onTap: onTap,
);
}
void _showLogoutDialog(BuildContext context) {
showDialog(
context: context,
builder: (ctx) => AlertDialog(
title: Text(context.tr('logout')),
content: Text(context.tr('logout_confirmation')),
actions: [
TextButton(
onPressed: () => Navigator.pop(ctx),
child: Text(context.tr('no')),
),
TextButton(
onPressed: () {
ProfileCubit.get(context).logout();
Navigator.pop(ctx);
Navigator.of(context).pushReplacementNamed('/login'); // تأكد من وجود هذا الروت
},
child: Text(
context.tr('yes'),
style: const TextStyle(color: Colors.red),
),
),
],
),
);
}
}