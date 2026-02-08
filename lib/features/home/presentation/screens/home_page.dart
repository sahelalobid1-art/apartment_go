import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:apartment_go/core/localization/app_localizations.dart';
import '../../../../core/database/cache/cache_helper.dart';
import '../../../../core/style/app_colors.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../owner_apartments/presentation/screens/my_apartments_screen.dart';
import '../../../owner_apartments/presentation/cubit/owner_apartments_cubit.dart';
import '../../../../injection_container.dart' as di;
import '../cubit/home_cubit.dart';
import '../cubit/home_state.dart';
import '../widgets/home_widgets.dart';
import '../../../apartments/presentation/cubit/apartments_cubit.dart';
import '../../../apartments/presentation/cubit/apartments_state.dart';
import '../../../apartments/presentation/widgets/apartment_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final langCode = Localizations.localeOf(context).languageCode;
      HomeCubit.get(context).initHomeData(langCode);
      ApartmentsCubit.get(context).getApartments();
    });
  }

  bool get isOwner {
    final userType = CacheHelper.getData(key: 'user_type');
    return userType == 'owner';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            final langCode = Localizations.localeOf(context).languageCode;
            HomeCubit.get(context).initHomeData(langCode);
            ApartmentsCubit.get(context).getApartments();
          },
          color: AppColors.primary,
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                
                BlocBuilder<HomeCubit, HomeState>(
                  buildWhen: (previous, current) => previous.bannersState != current.bannersState,
                  builder: (context, state) {
                    if (state.bannersState == RequestState.loading) {
                      return const SizedBox(height: 200, child: Center(child: CircularProgressIndicator()));
                    } else if (state.bannersState == RequestState.error) {
                      return SizedBox(height: 100, child: Center(child: Text(state.bannersMessage)));
                    }
                    return SizedBox(
                      height: 180,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        itemCount: state.banners.length,
                        itemBuilder: (context, index) => BannerCard(banner: state.banners[index]),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                
                SectionHeader(title: context.tr('explore_cities')),
                
                BlocBuilder<HomeCubit, HomeState>(
                  buildWhen: (previous, current) => previous.governoratesState != current.governoratesState,
                  builder: (context, state) {
                    if (state.governoratesState == RequestState.loading) {
                      return const SizedBox(height: 100, child: Center(child: CircularProgressIndicator()));
                    } else if (state.governoratesState == RequestState.error) {
                      return Center(child: Text(context.tr('failed_load_cities')));
                    }
                    return SizedBox(
                      height: 120,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        itemCount: state.governorates.length,
                        itemBuilder: (context, index) => GovernorateCard(governorate: state.governorates[index]),
                      ),
                    );
                  },
                ),
                
                const SizedBox(height: 10),
                BlocBuilder<HomeCubit, HomeState>(
                  buildWhen: (previous, current) => previous.amenitiesState != current.amenitiesState,
                  builder: (context, state) {
                    if (state.amenities.isEmpty) return const SizedBox();
                    return SizedBox(
                      height: 50,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        physics: const BouncingScrollPhysics(),
                        itemCount: state.amenities.length,
                        itemBuilder: (context, index) => AmenityChip(amenity: state.amenities[index]),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),
                
                SectionHeader(
                  title: context.tr('recommended'),
                  onSeeAll: () {},
                ),
                BlocBuilder<ApartmentsCubit, ApartmentsState>(
                  buildWhen: (previous, current) => previous.apartmentsState != current.apartmentsState,
                  builder: (context, state) {
                    if (state.apartmentsState == ApartmentsRequestState.loading) {
                      return const Center(child: Padding(padding: EdgeInsets.all(40), child: CircularProgressIndicator()));
                    } else if (state.apartmentsState == ApartmentsRequestState.error) {
                      return Center(
                        child: Column(
                          children: [
                            const Icon(Icons.error_outline, size: 40, color: Colors.grey),
                            const SizedBox(height: 10),
                            Text(state.apartmentsMessage.isEmpty ? "Error" : state.apartmentsMessage),
                            TextButton(
                                onPressed: () => ApartmentsCubit.get(context).getApartments(),
                                child: Text(context.tr('retry')))
                          ],
                        ),
                      );
                    } else if (state.apartments.isEmpty) {
                      return Center(child: Padding(padding: const EdgeInsets.all(20), child: Text(context.tr('no_apartments'))));
                    }
                    return ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.apartments.length,
                      itemBuilder: (context, index) {
                        return ApartmentCard(apartment: state.apartments[index]);
                      },
                    );
                  },
                ),
                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: isOwner
          ? FloatingActionButton.extended(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MultiBlocProvider(
                      providers: [
                        BlocProvider.value(value: HomeCubit.get(context)),
                        BlocProvider(create: (_) => di.sl<OwnerApartmentsCubit>()),
                      ],
                      child: const MyApartmentsScreen(),
                    ),
                  ),
                );
              },
              backgroundColor: AppColors.primary,
              icon: const Icon(Icons.apartment, color: Colors.white),
              label: Text(
                context.tr('my_apartments'),
                style: const TextStyle(color: Colors.white),
              ),
            )
          : null,
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: BlocBuilder<HomeCubit, HomeState>(
                  buildWhen: (previous, current) => 
                      previous.currentAddress != current.currentAddress || 
                      previous.addressState != current.addressState,
                  builder: (context, state) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(context.tr('location_label'), style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                        Row(
                          children: [
                            const Icon(Icons.location_on, color: AppColors.primary, size: 20),
                            const SizedBox(width: 5),
                            Expanded(
                              child: state.addressState == RequestState.loading
                                  ? const Text("Locating...", style: TextStyle(fontSize: 14, color: Colors.grey))
                                  : Text(
                                      state.currentAddress,
                                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                            ),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  color: Theme.of(context).cardColor, 
                  borderRadius: BorderRadius.circular(10), 
                  boxShadow: [
                    BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 5))
                  ]
                ),
                child: IconButton(
                  icon: const Icon(Icons.notifications_none, color: AppColors.primary),
                  onPressed: () {},
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: CustomTextField(
                  controller: TextEditingController(),
                  label: context.tr('search_hint'),
                  prefixIcon: Icons.search,
                ),
              ),
              const SizedBox(width: 15),
              Container(
                height: 55,
                width: 55,
                decoration: BoxDecoration(color: AppColors.primary, borderRadius: BorderRadius.circular(10)),
                child: IconButton(
                  icon: const Icon(Icons.tune, color: Colors.white),
                  onPressed: () {},
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}