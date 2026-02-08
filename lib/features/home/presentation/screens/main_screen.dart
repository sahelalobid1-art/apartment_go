import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:apartment_go/core/localization/app_localizations.dart';
import '../../../../core/style/app_colors.dart';
import '../../../../injection_container.dart' as di;
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../../../apartments/presentation/cubit/apartments_cubit.dart';
import '../../../profile/presentation/cubit/profile_cubit.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import 'home_page.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final langCode = Localizations.localeOf(context).languageCode;

    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => di.sl<HomeCubit>()..initHomeData(langCode)),
        BlocProvider(create: (context) => di.sl<ApartmentsCubit>()..getApartments()),
        BlocProvider(create: (context) => di.sl<ProfileCubit>()), // إضافة ProfileCubit
      ],
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          final cubit = HomeCubit.get(context);
          
          final List<Widget> pages = [
            const HomePage(),
            Center(child: Text(context.tr('favorites_nav'))),
            Center(child: Text(context.tr('bookings_nav'))),
            Center(child: Text(context.tr('messages_nav'))),
            const ProfileScreen(), // استبدال بصفحة البروفايل
          ];

          return Scaffold(
            body: pages[state.bottomNavIndex],
            bottomNavigationBar: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5)),
                ],
              ),
              child: BottomNavigationBar(
                currentIndex: state.bottomNavIndex,
                onTap: cubit.changeBottomNavIndex,
                type: BottomNavigationBarType.fixed,
                backgroundColor: Theme.of(context).cardColor,
                selectedItemColor: AppColors.primary,
                unselectedItemColor: Colors.grey,
                showUnselectedLabels: true,
                items: [
                  BottomNavigationBarItem(
                    icon: const Icon(Icons.home_outlined),
                    activeIcon: const Icon(Icons.home),
                    label: context.tr('home_nav'),
                  ),
                  BottomNavigationBarItem(
                    icon: const Icon(Icons.favorite_outline),
                    activeIcon: const Icon(Icons.favorite),
                    label: context.tr('favorites_nav'),
                  ),
                  BottomNavigationBarItem(
                    icon: const Icon(Icons.calendar_today_outlined),
                    activeIcon: const Icon(Icons.calendar_today),
                    label: context.tr('bookings_nav'),
                  ),
                  BottomNavigationBarItem(
                    icon: const Icon(Icons.chat_bubble_outline),
                    activeIcon: const Icon(Icons.chat_bubble),
                    label: context.tr('messages_nav'),
                  ),
                  BottomNavigationBarItem(
                    icon: const Icon(Icons.person_outline),
                    activeIcon: const Icon(Icons.person),
                    label: context.tr('profile_nav'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}