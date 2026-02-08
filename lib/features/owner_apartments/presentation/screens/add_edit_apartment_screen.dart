import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import '../../../../core/localization/app_localizations.dart';
import '../../../../core/style/app_colors.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../home/presentation/cubit/home_cubit.dart';
import '../../../home/presentation/cubit/home_state.dart';
import '../../domain/entities/owner_apartment_entity.dart';
import '../cubit/owner_apartments_cubit.dart';
import '../cubit/owner_apartments_state.dart';

class AddEditApartmentScreen extends StatefulWidget {
  final OwnerApartmentEntity? apartment;

  const AddEditApartmentScreen({super.key, this.apartment});

  @override
  State<AddEditApartmentScreen> createState() => _AddEditApartmentScreenState();
}

class _AddEditApartmentScreenState extends State<AddEditApartmentScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _addressController = TextEditingController();
  final _priceController = TextEditingController();
  final _bedroomsController = TextEditingController();
  final _bathroomsController = TextEditingController();
  final _areaController = TextEditingController();
  final _maxGuestsController = TextEditingController();

  String? selectedGovernorate;
  String? selectedCity;
  String? selectedStatus;
  List<String> selectedAmenities = [];
  List<File> selectedImages = [];
  final ImagePicker _picker = ImagePicker();

  bool get isEditMode => widget.apartment != null;

  @override
  void initState() {
    super.initState();
    if (isEditMode) {
      _titleController.text = widget.apartment!.title;
      _descriptionController.text = widget.apartment!.description;
      _addressController.text = widget.apartment!.address;
      _priceController.text = widget.apartment!.pricePerNight.toString();
      _bedroomsController.text = widget.apartment!.bedrooms.toString();
      _bathroomsController.text = widget.apartment!.bathrooms.toString();
      _areaController.text = widget.apartment!.area.toString();
      _maxGuestsController.text = widget.apartment!.maxGuests.toString();
      selectedGovernorate = widget.apartment!.governorate;
      selectedCity = widget.apartment!.city;
      selectedStatus = widget.apartment!.status;
      selectedAmenities = List.from(widget.apartment!.amenities);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _addressController.dispose();
    _priceController.dispose();
    _bedroomsController.dispose();
    _bathroomsController.dispose();
    _areaController.dispose();
    _maxGuestsController.dispose();
    super.dispose();
  }

  Future<void> _pickImages() async {
    final List<XFile> images = await _picker.pickMultiImage();
    if (images.isNotEmpty) {
      setState(() {
        selectedImages = images.map((image) => File(image.path)).toList();
      });
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    if (!isEditMode && selectedImages.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.tr('at_least_one_image')),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    final cubit = OwnerApartmentsCubit.get(context);

    if (isEditMode) {
      cubit.updateApartment(
        id: widget.apartment!.id,
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        status: selectedStatus,
        pricePerNight: double.tryParse(_priceController.text.trim()),
      );
    } else {
      cubit.createApartment(
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim(),
        governorate: selectedGovernorate!,
        city: selectedCity!,
        address: _addressController.text.trim(),
        pricePerNight: double.parse(_priceController.text.trim()),
        bedrooms: int.parse(_bedroomsController.text.trim()),
        bathrooms: int.parse(_bathroomsController.text.trim()),
        area: double.parse(_areaController.text.trim()),
        maxGuests: int.parse(_maxGuestsController.text.trim()),
        amenities: selectedAmenities,
        images: selectedImages,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.tr(isEditMode ? 'edit_apartment' : 'add_apartment')),
        centerTitle: true,
      ),
      body: BlocConsumer<OwnerApartmentsCubit, OwnerApartmentsState>(
        listener: (context, state) {
          if (state.createState == OwnerApartmentsRequestState.loaded ||
              state.updateState == OwnerApartmentsRequestState.loaded) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(context.tr(isEditMode ? state.updateMessage : state.createMessage)),
                backgroundColor: Colors.green,
              ),
            );
            Navigator.pop(context);
          } else if (state.createState == OwnerApartmentsRequestState.error ||
              state.updateState == OwnerApartmentsRequestState.error) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(isEditMode ? state.updateMessage : state.createMessage),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
        builder: (context, state) {
          final isLoading = state.createState == OwnerApartmentsRequestState.loading ||
              state.updateState == OwnerApartmentsRequestState.loading;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomTextField(
                    controller: _titleController,
                    label: context.tr('title'),
                    prefixIcon: Icons.title,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return context.tr('required_field');
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  
                  CustomTextField(
                    controller: _descriptionController,
                    label: context.tr('description'),
                    prefixIcon: Icons.description,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return context.tr('required_field');
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  if (!isEditMode) ...[
                    BlocBuilder<HomeCubit, HomeState>(
                      builder: (context, homeState) {
                        if (homeState.governoratesState == RequestState.loaded) {
                          return DropdownButtonFormField<String>(
                            value: selectedGovernorate,
                            decoration: InputDecoration(
                              labelText: context.tr('governorate'),
                              prefixIcon: const Icon(Icons.location_city, color: AppColors.primary),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            items: homeState.governorates.map((gov) {
                              return DropdownMenuItem(
                                value: gov.name,
                                child: Text(context.tr(gov.name)),
                              );
                            }).toList(),
                            onChanged: (value) {
                              setState(() {
                                selectedGovernorate = value;
                                selectedCity = null;
                              });
                            },
                            validator: (value) {
                              if (value == null) return context.tr('required_field');
                              return null;
                            },
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                    const SizedBox(height: 16),
                    
                    CustomTextField(
                      controller: TextEditingController(text: selectedCity),
                      label: context.tr('city'),
                      prefixIcon: Icons.location_on,
                      onTap: () {
                        if (selectedGovernorate == null) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text(context.tr('select_governorate'))),
                          );
                          return;
                        }
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: Text(context.tr('select_city')),
                            content: TextField(
                              onChanged: (value) => selectedCity = value,
                              decoration: InputDecoration(hintText: context.tr('enter_address')),
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: Text(context.tr('cancel')),
                              ),
                              TextButton(
                                onPressed: () {
                                  setState(() {});
                                  Navigator.pop(ctx);
                                },
                                child: Text(context.tr('save')),
                              ),
                            ],
                          ),
                        );
                      },
                      validator: (value) {
                        if (selectedCity == null || selectedCity!.isEmpty) {
                          return context.tr('required_field');
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    
                    CustomTextField(
                      controller: _addressController,
                      label: context.tr('address'),
                      prefixIcon: Icons.home,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return context.tr('required_field');
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                  ],

                  CustomTextField(
                    controller: _priceController,
                    label: context.tr('price_per_night'),
                    prefixIcon: Icons.attach_money,
                    type: TextInputType.number,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return context.tr('required_field');
                      }
                      if (double.tryParse(value) == null) {
                        return context.tr('enter_price');
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),

                  if (!isEditMode) ...[
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: _bedroomsController,
                            label: context.tr('bedrooms'),
                            prefixIcon: Icons.bed,
                            type: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return context.tr('required_field');
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: CustomTextField(
                            controller: _bathroomsController,
                            label: context.tr('bathrooms'),
                            prefixIcon: Icons.bathroom,
                            type: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return context.tr('required_field');
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: _areaController,
                            label: context.tr('area'),
                            prefixIcon: Icons.square_foot,
                            type: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return context.tr('required_field');
                              }
                              return null;
                            },
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: CustomTextField(
                            controller: _maxGuestsController,
                            label: context.tr('max_guests'),
                            prefixIcon: Icons.people,
                            type: TextInputType.number,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return context.tr('required_field');
                              }
                              return null;
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    
                    Text(
                      context.tr('select_amenities'),
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    BlocBuilder<HomeCubit, HomeState>(
                      builder: (context, homeState) {
                        if (homeState.amenitiesState == RequestState.loaded) {
                          return Wrap(
                            spacing: 8,
                            children: homeState.amenities.map((amenity) {
                              final isSelected = selectedAmenities.contains(amenity.name);
                              return FilterChip(
                                label: Text(context.tr(amenity.name)),
                                selected: isSelected,
                                onSelected: (selected) {
                                  setState(() {
                                    if (selected) {
                                      selectedAmenities.add(amenity.name);
                                    } else {
                                      selectedAmenities.remove(amenity.name);
                                    }
                                  });
                                },
                                selectedColor: AppColors.primary.withOpacity(0.3),
                              );
                            }).toList(),
                          );
                        }
                        return const SizedBox();
                      },
                    ),
                    const SizedBox(height: 16),
                    
                    Text(
                      context.tr('select_images'),
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),
                    GestureDetector(
                      onTap: _pickImages,
                      child: Container(
                        height: 150,
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.grey),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: selectedImages.isEmpty
                            ? const Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(Icons.add_a_photo, size: 50, color: Colors.grey),
                                    SizedBox(height: 10),
                                    Text('Tap to select images'),
                                  ],
                                ),
                              )
                            : ListView.builder(
                                scrollDirection: Axis.horizontal,
                                itemCount: selectedImages.length,
                                itemBuilder: (context, index) {
                                  return Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: Stack(
                                      children: [
                                        Image.file(
                                          selectedImages[index],
                                          width: 120,
                                          height: 120,
                                          fit: BoxFit.cover,
                                        ),
                                        Positioned(
                                          top: 0,
                                          right: 0,
                                          child: IconButton(
                                            icon: const Icon(Icons.close, color: Colors.red),
                                            onPressed: () {
                                              setState(() {
                                                selectedImages.removeAt(index);
                                              });
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],

                  if (isEditMode) ...[
                    DropdownButtonFormField<String>(
                      value: selectedStatus,
                      decoration: InputDecoration(
                        labelText: context.tr('status'),
                        prefixIcon: const Icon(Icons.info, color: AppColors.primary),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                      items: [
                        DropdownMenuItem(
                          value: 'available',
                          child: Text(context.tr('available')),
                        ),
                        DropdownMenuItem(
                          value: 'unavailable',
                          child: Text(context.tr('unavailable')),
                        ),
                      ],
                      onChanged: (value) {
                        setState(() => selectedStatus = value);
                      },
                    ),
                    const SizedBox(height: 16),
                  ],

                  const SizedBox(height: 30),
                  
                  CustomButton(
                    text: context.tr('save'),
                    onPressed: _submit,
                    isLoading: isLoading,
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