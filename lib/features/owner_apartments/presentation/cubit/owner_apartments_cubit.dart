import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/create_apartment_usecase.dart';
import '../../domain/usecases/delete_apartment_usecase.dart';
import '../../domain/usecases/get_my_apartments_usecase.dart';
import '../../domain/usecases/update_apartment_usecase.dart';
import 'owner_apartments_state.dart';

class OwnerApartmentsCubit extends Cubit<OwnerApartmentsState> {
  final GetMyApartmentsUseCase getMyApartmentsUseCase;
  final CreateApartmentUseCase createApartmentUseCase;
  final UpdateApartmentUseCase updateApartmentUseCase;
  final DeleteApartmentUseCase deleteApartmentUseCase;

  OwnerApartmentsCubit({
    required this.getMyApartmentsUseCase,
    required this.createApartmentUseCase,
    required this.updateApartmentUseCase,
    required this.deleteApartmentUseCase,
  }) : super(const OwnerApartmentsState());

  static OwnerApartmentsCubit get(context) => BlocProvider.of(context);

  Future<void> getMyApartments() async {
    if (kDebugMode) {
      print('🏠 [CUBIT] Getting my apartments...');
    }
    emit(state.copyWith(apartmentsState: OwnerApartmentsRequestState.loading));
    
    final result = await getMyApartmentsUseCase();
    
    result.fold(
      (failure) {
        if (kDebugMode) {
          print('❌ [CUBIT] Get apartments failed: ${failure.errMessage}');
        }
        emit(state.copyWith(
          apartmentsState: OwnerApartmentsRequestState.error,
          message: failure.errMessage,
        ));
      },
      (apartments) {
        if (kDebugMode) {
          print('✅ [CUBIT] Got ${apartments.length} apartments');
        }
        emit(state.copyWith(
          apartmentsState: OwnerApartmentsRequestState.loaded,
          apartments: apartments,
        ));
      },
    );
  }

  Future<void> createApartment({
    required String title,
    required String description,
    required String governorate,
    required String city,
    required String address,
    required double pricePerNight,
    required int bedrooms,
    required int bathrooms,
    required double area,
    required int maxGuests,
    required List<String> amenities,
    required List<File> images,
  }) async {
    if (kDebugMode) {
      print('🔄 [CUBIT] Creating apartment...');
      print('   Title: $title');
      print('   Governorate: $governorate');
      print('   City: $city');
      print('   Address: $address');
      print('   Price: $pricePerNight');
      print('   Bedrooms: $bedrooms');
      print('   Bathrooms: $bathrooms');
      print('   Area: $area');
      print('   Max Guests: $maxGuests');
      print('   Amenities: $amenities');
      print('   Images: ${images.length} files');
    }
    
    emit(state.copyWith(createState: OwnerApartmentsRequestState.loading));
    
    try {
      final result = await createApartmentUseCase(
        title: title,
        description: description,
        governorate: governorate,
        city: city,
        address: address,
        pricePerNight: pricePerNight,
        bedrooms: bedrooms,
        bathrooms: bathrooms,
        area: area,
        maxGuests: maxGuests,
        amenities: amenities,
        images: images,
      );
      
      result.fold(
        (failure) {
          if (kDebugMode) {
            print('❌ [CUBIT] Create apartment failed: ${failure.errMessage}');
          }
          emit(state.copyWith(
            createState: OwnerApartmentsRequestState.error,
            createMessage: failure.errMessage,
          ));
        },
        (apartment) {
          if (kDebugMode) {
            print('✅ [CUBIT] Apartment created successfully with ID: ${apartment.id}');
          }
          emit(state.copyWith(
            createState: OwnerApartmentsRequestState.loaded,
            createMessage: "apartment_created",
          ));
          getMyApartments();
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('💥 [CUBIT] Unexpected error: $e');
      }
      emit(state.copyWith(
        createState: OwnerApartmentsRequestState.error,
        createMessage: e.toString(),
      ));
    }
  }

  Future<void> updateApartment({
    required int id,
    String? title,
    String? description,
    String? status,
    double? pricePerNight,
  }) async {
    if (kDebugMode) {
      print('🔄 [CUBIT] Updating apartment $id...');
    }
    emit(state.copyWith(updateState: OwnerApartmentsRequestState.loading));
    
    final result = await updateApartmentUseCase(
      id: id,
      title: title,
      description: description,
      status: status,
      pricePerNight: pricePerNight,
    );
    
    result.fold(
      (failure) {
        if (kDebugMode) {
          print('❌ [CUBIT] Update failed: ${failure.errMessage}');
        }
        emit(state.copyWith(
          updateState: OwnerApartmentsRequestState.error,
          updateMessage: failure.errMessage,
        ));
      },
      (apartment) {
        if (kDebugMode) {
          print('✅ [CUBIT] Apartment updated');
        }
        emit(state.copyWith(
          updateState: OwnerApartmentsRequestState.loaded,
          updateMessage: "apartment_updated",
        ));
        getMyApartments();
      },
    );
  }

  Future<void> deleteApartment(int id) async {
    if (kDebugMode) {
      print('🔄 [CUBIT] Deleting apartment $id...');
    }
    emit(state.copyWith(deleteState: OwnerApartmentsRequestState.loading));
    
    final result = await deleteApartmentUseCase(id);
    
    result.fold(
      (failure) {
        if (kDebugMode) {
          print('❌ [CUBIT] Delete failed: ${failure.errMessage}');
        }
        emit(state.copyWith(
          deleteState: OwnerApartmentsRequestState.error,
          deleteMessage: failure.errMessage,
        ));
      },
      (_) {
        if (kDebugMode) {
          print('✅ [CUBIT] Apartment deleted');
        }
        emit(state.copyWith(
          deleteState: OwnerApartmentsRequestState.loaded,
          deleteMessage: "apartment_deleted",
        ));
        getMyApartments();
      },
    );
  }

  void resetCreateState() {
    emit(state.copyWith(
      createState: OwnerApartmentsRequestState.initial,
      createMessage: '',
    ));
  }

  void resetUpdateState() {
    emit(state.copyWith(
      updateState: OwnerApartmentsRequestState.initial,
      updateMessage: '',
    ));
  }

  void resetDeleteState() {
    emit(state.copyWith(
      deleteState: OwnerApartmentsRequestState.initial,
      deleteMessage: '',
    ));
  }
}