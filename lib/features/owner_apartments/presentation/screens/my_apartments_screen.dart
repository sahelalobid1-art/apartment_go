import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/style/app_colors.dart';
import '../../../home/presentation/cubit/home_cubit.dart';
import '../cubit/owner_apartments_cubit.dart';
import '../cubit/owner_apartments_state.dart';
import '../widgets/owner_apartment_card.dart';
import 'add_edit_apartment_screen.dart';

class MyApartmentsScreen extends StatefulWidget {
  const MyApartmentsScreen({super.key});

  @override
  State<MyApartmentsScreen> createState() => _MyApartmentsScreenState();
}

class _MyApartmentsScreenState extends State<MyApartmentsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      OwnerApartmentsCubit.get(context).getMyApartments();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr('my_apartments')),
        centerTitle: true,
      ),
      body: BlocConsumer<OwnerApartmentsCubit, OwnerApartmentsState>(
        listener: (context, state) {
          if (state.deleteState == OwnerApartmentsRequestState.loaded) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(context.tr(state.deleteMessage)),
                backgroundColor: Colors.green,
              ),
            );
            OwnerApartmentsCubit.get(context).resetDeleteState();
          } else if (state.deleteState == OwnerApartmentsRequestState.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.deleteMessage),
                backgroundColor: Colors.red,
              ),
            );
            OwnerApartmentsCubit.get(context).resetDeleteState();
          }
        },
        builder: (context, state) {
          if (state.apartmentsState == OwnerApartmentsRequestState.loading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state.apartmentsState == OwnerApartmentsRequestState.error) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, size: 60, color: Colors.grey),
                  const SizedBox(height: 20),
                  Text(
                    state.message,
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () => OwnerApartmentsCubit.get(context).getMyApartments(),
                    style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary),
                    child: Text(context.tr('retry'), style: const TextStyle(color: Colors.white)),
                  ),
                ],
              ),
            );
          } else if (state.apartments.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.apartment, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 20),
                  Text(
                    context.tr('no_my_apartments'),
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    context.tr('add_first_apartment'),
                    style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => OwnerApartmentsCubit.get(context).getMyApartments(),
            color: AppColors.primary,
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.apartments.length,
              itemBuilder: (context, index) {
                return OwnerApartmentCard(apartment: state.apartments[index]);
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => MultiBlocProvider(
                providers: [
                  BlocProvider.value(value: OwnerApartmentsCubit.get(context)),
                  BlocProvider.value(value: HomeCubit.get(context)), // إضافة هذا السطر
                ],
                child: const AddEditApartmentScreen(),
              ),
            ),
          );
        },
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add, color: Colors.white),
        label: Text(context.tr('add_apartment'), style: const TextStyle(color: Colors.white)),
      ),
    );
  }
}