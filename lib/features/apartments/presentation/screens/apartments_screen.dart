import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:apartment_go/core/localization/app_localizations.dart';
import '../../../../injection_container.dart' as di;
import '../../../../core/widgets/custom_text_field.dart';
import '../cubit/apartments_cubit.dart';
import '../cubit/apartments_state.dart';
import '../widgets/apartment_card.dart';

class ApartmentsScreen extends StatelessWidget {
  const ApartmentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => di.sl<ApartmentsCubit>()..getApartments(),
      child: Scaffold(
        appBar: AppBar(
          title: Text(context.tr('explore_apartments')), // استخدام الترجمة الموحدة
          actions: [
            IconButton(onPressed: () {}, icon: const Icon(Icons.filter_list_alt)),
          ],
        ),
        body: Column(
          children: [
            // Search Bar
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: CustomTextField(
                controller: TextEditingController(),
                label: context.tr('search'),
                prefixIcon: Icons.search,
                onTap: () {
                  // Implement Search Logic Here
                },
              ),
            ),
            
            // List
            Expanded(
              child: BlocBuilder<ApartmentsCubit, ApartmentsState>(
                builder: (context, state) {
                  if (state.apartmentsState == ApartmentsRequestState.loading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state.apartmentsState == ApartmentsRequestState.error) {
                    return Center(child: Text(state.apartmentsMessage));
                  } else if (state.apartments.isEmpty) {
                    return Center(child: Text(context.tr('no_apartments')));
                  }
                  
                  return ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: state.apartments.length,
                    itemBuilder: (context, index) {
                      return ApartmentCard(apartment: state.apartments[index]);
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
