import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:propertify/l10n/app_localizations.dart';
import 'package:propertify/utils/common_widgets/common_custom_button.dart';
import 'package:propertify/utils/common_widgets/common_textfield.dart';
import 'package:propertify/utils/common_widgets/common_dropdown.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:propertify/features/create_post/bloc/create_post_bloc.dart';
import 'package:propertify/features/create_post/presentation/widgets/address_input.dart';
import 'package:propertify/features/create_post/presentation/widgets/property_type_selector.dart';
import 'package:propertify/features/sales/bloc/sales_bloc.dart';
import 'package:propertify/features/sales/models/create_sales_data_model.dart';
import 'package:propertify/features/sales/models/sales_model.dart';
import 'package:propertify/features/sales/presentation/create_sales_media.dart';
import 'package:propertify/utils/common_widgets/dynamic_list_field.dart';

class CreateSalesScreen extends StatefulWidget {
  static const String routeName = '/create-sales';

  final SaleRecord? saleToEdit;

  const CreateSalesScreen({super.key, this.saleToEdit});

  @override
  State<CreateSalesScreen> createState() => _CreateSalesScreenState();
}

class _CreateSalesScreenState extends State<CreateSalesScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _projectNameController = TextEditingController();
  final TextEditingController _reraController = TextEditingController();
  final TextEditingController _areaController = TextEditingController();
  final TextEditingController _noOfFloorsController = TextEditingController();
  final TextEditingController _noOfUnitsController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _cityController = TextEditingController();
  final TextEditingController _stateController = TextEditingController();
  final TextEditingController _publicFacilitiesController =
      TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _specController = TextEditingController();
  final TextEditingController _saleSpecificationController =
      TextEditingController();
  final TextEditingController _minPriceController = TextEditingController();
  final TextEditingController _maxPriceController = TextEditingController();
  final TextEditingController _possessionDateController =
      TextEditingController();
  final TextEditingController _launchDateController =
      TextEditingController();

  String _selectedAreaUnit = 'SqFts';

  double? _selectedLatitude;
  double? _selectedLongitude;
  String? _selectedCity;
  String? _selectedAddress;

  String? _selectedProjectStatus;
  String? _selectedApprovalAuthority;
  final List<String> _selectedConfigurations = [];

  @override
  void initState() {
    super.initState();
    _selectedAreaUnit = widget.saleToEdit?.areaUnit ?? 'SqFts';
    if (widget.saleToEdit != null) {
      final sale = widget.saleToEdit!;
      _projectNameController.text = sale.projectName ?? '';
      _reraController.text = sale.reraNumber ?? '';
      _areaController.text = sale.area?.toString() ?? '';
      _noOfUnitsController.text = sale.noOfUnits?.toString() ?? '';
      _addressController.text = sale.address ?? '';
      _cityController.text = sale.city ?? '';
      _stateController.text = sale.state ?? '';
      _publicFacilitiesController.text = sale.publicFacilities ?? '';
      _descriptionController.text = sale.description ?? '';
      _specController.text = sale.specifications ?? '';
      _saleSpecificationController.text = sale.saleSpecification ?? '';
      _minPriceController.text = sale.minPrice?.toString() ?? '';
      _maxPriceController.text = sale.maxPrice?.toString() ?? '';
      _possessionDateController.text = sale.possessionDate ?? '';
      _selectedLatitude = sale.latitude;
      _selectedLongitude = sale.longitude;
      _selectedCity = sale.city;
      _selectedAddress = sale.address;

      if (sale.propertyType != null && sale.propertyType!.isNotEmpty) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          context.read<CreatePostBloc>().add(
            CreatePostEvent.propertyTypeChanged(
              propertyType: sale.propertyType!,
            ),
          );
        });
      }

      WidgetsBinding.instance.addPostFrameCallback((_) {
        context.read<SalesBloc>().add(
          SalesEvent.updateSalesDetails(
            createSalesDataModel: CreateSalesDataModel(
              projectIdToEdit: sale.id,
              propertyType: sale.propertyType,
              projectName: sale.projectName,
              rera: sale.reraNumber,
              area: sale.area?.toDouble(),
              areaUnit: sale.areaUnit,
              noOfUnits: sale.noOfUnits,
              description: sale.description,
              specifications: sale.specifications,
              address: sale.address,
              city: sale.city,
              state: sale.state,
              location: sale.location,
              latitude: sale.latitude,
              longitude: sale.longitude,
              publicFacilities: sale.publicFacilities,
              minPrice: sale.minPrice,
              maxPrice: sale.maxPrice,
              saleSpecification: sale.saleSpecification,
              possessionDate: sale.possessionDate,
            ),
          ),
        );
      });
    }
  }

  @override
  void dispose() {
    _projectNameController.dispose();
    _reraController.dispose();
    _areaController.dispose();
    _noOfFloorsController.dispose();
    _noOfUnitsController.dispose();
    _addressController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _publicFacilitiesController.dispose();
    _descriptionController.dispose();
    _specController.dispose();
    _saleSpecificationController.dispose();
    _minPriceController.dispose();
    _maxPriceController.dispose();
    _possessionDateController.dispose();
    _launchDateController.dispose();
    super.dispose();
  }

  Future<void> _selectLaunchDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _launchDateController.text = DateFormat(
          'dd-MM-yyyy',
        ).format(picked);
      });
    }
  }

  Future<void> _selectPossessionDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _possessionDateController.text = DateFormat(
          'dd-MM-yyyy',
        ).format(picked);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Theme.of(context).primaryColor.withValues(alpha: 0.2),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black87),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.saleToEdit != null ? 'Edit Sales Project' : l10n.createSalesProject,
          style: const TextStyle(
            color: Colors.black87,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocListener<SalesBloc, SalesState>(
        listener: (context, state) {
          final msg = state.notifyStatus?.message;
          if (msg != null && msg.isNotEmpty) {}
        },
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CommonTextFormField(
                  label: l10n.projectName,
                  controller: _projectNameController,
                  isRequired: true,
                  maxLength: 30,
                  validator: (v) =>
                      v == null || v.trim().isEmpty ? l10n.required : null,
                ),
                const SizedBox(height: 16),
                CommonTextFormField(
                  label: l10n.reraNumber,
                  controller: _reraController,
                  isRequired: false,
                ),
                const SizedBox(height: 16),
                const PropertyTypeSelector(),
                const SizedBox(height: 16),
                // Dynamic fields based on Property Type selection
                BlocBuilder<CreatePostBloc, CreatePostState>(
                  builder: (context, state) {
                    final type = state.selectedPropertyType
                        .toLowerCase()
                        .trim();

                    String unitsLabel = l10n.noOfUnits;
                    String areaLabel = l10n.totalBuiltUpArea;
                    bool showFloors = false;

                    if (type == 'apartment' || type == 'apartments') {
                      unitsLabel = l10n.noOfFlats;
                      showFloors = true;
                    } else if (type == 'villa' || type == 'villas') {
                      unitsLabel = l10n.noOfVillas;
                    } else if (type == 'open plot' ||
                        type == 'plots' ||
                        type == 'properties') {
                      unitsLabel = l10n.noOfPlots;
                      areaLabel = l10n.totalProjectArea;
                    }

                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (showFloors) ...[
                          CommonDropdownFormField<int>(
                            label: l10n.noOfFloors,
                            isRequired: true,
                            value: _noOfFloorsController.text.isEmpty
                                ? null
                                : int.tryParse(_noOfFloorsController.text),
                            items: List.generate(
                              50,
                              (index) => DropdownMenuItem(
                                value: index + 1,
                                child: Text('${index + 1}'),
                              ),
                            ),
                            onChanged: (val) {
                              setState(() {
                                _noOfFloorsController.text =
                                    val?.toString() ?? '';
                              });
                            },
                          ),
                          const SizedBox(height: 16),
                        ],
                        CommonTextFormField(
                          label: unitsLabel,
                          controller: _noOfUnitsController,
                          keyboardType: TextInputType.number,
                          textInputFormatter: [
                            FilteringTextInputFormatter.digitsOnly,
                          ],
                          isRequired: true,
                          validator: (v) =>
                              v == null || v.trim().isEmpty ? l10n.required : null,
                        ),
                        const SizedBox(height: 16),
                        CommonTextFormField(
                          label: areaLabel,
                          controller: _areaController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          textInputFormatter: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'^\d*\.?\d*'),
                            ),
                          ],
                          isRequired: true,
                          validator: (v) =>
                              v == null || v.trim().isEmpty ? l10n.required : null,
                        ),
                        const SizedBox(height: 16),
                        CommonDropdownFormField<String>(
                          label: l10n.measurement,
                          isRequired: true,
                          value: _selectedAreaUnit,
                          items: const [
                            DropdownMenuItem(
                              value: 'SqFts',
                              child: Text('SqFts'),
                            ),
                            DropdownMenuItem(
                              value: 'SqYards',
                              child: Text('SqYards'),
                            ),
                            DropdownMenuItem(
                              value: 'Acres',
                              child: Text('Acres'),
                            ),
                          ],
                          onChanged: (val) {
                            setState(() {
                              _selectedAreaUnit = val ?? 'SqFts';
                            });
                          },
                        ),
                        const SizedBox(height: 16),
                        _buildCategorySpecificFields(state.selectedPropertyType, l10n),
                      ],
                    );
                  },
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: CommonTextFormField(
                        label: l10n.minPrice,
                        controller: _minPriceController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        textInputFormatter: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^\d*\.?\d*'),
                          ),
                        ],
                        isRequired: true,
                        validator: (v) =>
                            v == null || v.trim().isEmpty ? l10n.required : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CommonTextFormField(
                        label: l10n.maxPrice,
                        controller: _maxPriceController,
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        textInputFormatter: [
                          FilteringTextInputFormatter.allow(
                            RegExp(r'^\d*\.?\d*'),
                          ),
                        ],
                        isRequired: true,
                        validator: (v) {
                          if (v == null || v.trim().isEmpty) return l10n.required;
                          final minP = double.tryParse(_minPriceController.text.trim()) ?? 0;
                          final maxP = double.tryParse(v.trim()) ?? 0;
                          if (minP > 0 && maxP < minP) {
                            return 'Max price must be ≥ min price';
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                CommonTextFormField(
                  label: l10n.saleSpecification,
                  controller: _saleSpecificationController,
                  hintText: l10n.saleSpecHint,
                  maxLength: 20,
                  textInputFormatter: [
                    LengthLimitingTextInputFormatter(20),
                  ],
                  maxlines: 2,
                ),
                const SizedBox(height: 16),
                GestureDetector(
                  onTap: _selectLaunchDate,
                  child: AbsorbPointer(
                    child: CommonTextFormField(
                      label: 'Project Launch Date',
                      controller: _launchDateController,
                      suffixIcon: const Icon(Icons.calendar_month),
                      hintText: 'Select Project Launch Date',
                    ),
                  ),
                ),
                if (_selectedProjectStatus == 'Under Construction') ...[
                  const SizedBox(height: 16),
                  GestureDetector(
                    onTap: _selectPossessionDate,
                    child: AbsorbPointer(
                      child: CommonTextFormField(
                        label: l10n.possessionDate,
                        controller: _possessionDateController,
                        suffixIcon: const Icon(Icons.calendar_month),
                        hintText: l10n.selectPossessionDate,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                // Address (reused from Create Post)
                AddressInput(
                  controller: _addressController,
                  onLocationSelected: (locationData) {
                    final address = locationData['address'] as String;
                    final city = locationData['city'] as String;
                    final village = locationData['village'] as String;
                    final stateVal = locationData['state'] as String;
                    final latitude = double.parse(
                      locationData['lat'] as String,
                    );
                    final longitude = double.parse(
                      locationData['long'] as String,
                    );

                    // Store locally for sales creation
                    _selectedAddress = address;
                    _addressController.text = address;
                    _selectedCity = village.trim().isNotEmpty
                        ? '$village, $city'
                        : city;
                    _cityController.text = _selectedCity ?? city;
                    _stateController.text = stateVal;
                    _selectedLatitude = latitude;
                    _selectedLongitude = longitude;

                    context.read<CreatePostBloc>().add(
                      CreatePostEvent.locationCoordinatesChanged(
                        address: address,
                        latitude: latitude,
                        longitude: longitude,
                      ),
                    );
                    context.read<CreatePostBloc>().add(
                      CreatePostEvent.locationChanged(
                        location: village.trim().isNotEmpty
                            ? '$city, $village'
                            : city,
                      ),
                    );
                  },
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: CommonTextFormField(
                        label: l10n.city,
                        controller: _cityController,
                        readOnly: true,
                        isRequired: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return l10n.pleaseChooseAddress;
                          }
                          return null;
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: CommonTextFormField(
                        label: l10n.state,
                        controller: _stateController,
                        readOnly: true,
                        isRequired: true,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return l10n.pleaseChooseAddress;
                          }
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const SizedBox(height: 16),
                // Description
                CommonTextFormField(
                  label: l10n.description,
                  controller: _descriptionController,
                  maxlines: 6,
                ),
                const SizedBox(height: 16),
                // Specifications with bullet points
                DynamicListField(
                  label: l10n.specifications,
                  controller: _specController,
                  hint: l10n.enterSpecification,
                ),
                const SizedBox(height: 16),
                // Public Facilities with bullet points
                DynamicListField(
                  label: l10n.publicFacilities,
                  controller: _publicFacilitiesController,
                  hint: l10n.enterPublicFacility,
                ),

                const SizedBox(height: 24),
                SafeArea(
                  child: SizedBox(
                    width: double.infinity,
                    child: CommonCustomButton(
                      buttonLabel: l10n.next,
                      onTap: () {
                        if (_formKey.currentState?.validate() ?? false) {
                          final createPostState = context
                              .read<CreatePostBloc>()
                              .state;

                          // Map property type to backend format
                          final String rawType = createPostState.selectedPropertyType;
                          final String lowerType = rawType.toLowerCase().trim();
                          String propertyType = rawType;

                          if (lowerType.contains('apartment')) {
                            propertyType = 'Apartments';
                          } else if (lowerType.contains('villa')) {
                            propertyType = 'Villas';
                          } else if (lowerType.contains('plot') ||
                              lowerType.contains('land') ||
                              lowerType.contains('properties')) {
                            propertyType = 'OpenPlot';
                          } else if (lowerType.contains('commercial')) {
                            propertyType = 'Commercial';
                          }

                          final String projectName = _projectNameController.text
                              .trim();
                          final String? rera =
                              _reraController.text.trim().isEmpty
                              ? null
                              : _reraController.text.trim();
                          final num area =
                              num.tryParse(_areaController.text.trim()) ?? 0;
                          final String areaUnit = _selectedAreaUnit
                              .toLowerCase();
                          final int? noOfUnits =
                              _noOfUnitsController.text.trim().isEmpty
                              ? null
                              : int.tryParse(_noOfUnitsController.text.trim());
                          final int? noOfFloors =
                              _noOfFloorsController.text.trim().isEmpty
                              ? null
                              : int.tryParse(_noOfFloorsController.text.trim());
                          final String? address =
                              (_selectedAddress ??
                                      _addressController.text.trim())
                                  .isEmpty
                              ? null
                              : (_selectedAddress ??
                                    _addressController.text.trim());
                          final String? city =
                              (_selectedCity ??
                                      createPostState.selectedLocation)
                                  .isEmpty
                              ? null
                              : (_selectedCity ??
                                    createPostState.selectedLocation);
                          final String? state =
                              _stateController.text.trim().isEmpty
                              ? null
                              : _stateController.text.trim();
                          final double? latitude =
                              _selectedLatitude ?? createPostState.latitude;
                          final double? longitude =
                              _selectedLongitude ?? createPostState.longitude;
                          final String? publicFacilities =
                              _publicFacilitiesController.text.trim().isEmpty
                              ? null
                              : _publicFacilitiesController.text.trim();
                          final String? description =
                              _descriptionController.text.trim().isEmpty
                              ? null
                              : _descriptionController.text.trim();
                          final String? specifications =
                              _specController.text.trim().isEmpty
                              ? null
                              : _specController.text.trim();

                          final num? minPrice = num.tryParse(
                            _minPriceController.text.trim(),
                          );
                          final num? maxPrice = num.tryParse(
                            _maxPriceController.text.trim(),
                          );

                          final String? possessionDate =
                              (_selectedProjectStatus == 'Under Construction' &&
                                      _possessionDateController.text.trim().isNotEmpty)
                                  ? _possessionDateController.text.trim()
                                  : (_launchDateController.text.trim().isNotEmpty
                                      ? _launchDateController.text.trim()
                                      : null);

                          final List<String> specParts = [];
                          if (_selectedProjectStatus != null && _selectedProjectStatus!.isNotEmpty) {
                            specParts.add(_selectedProjectStatus!);
                          }
                          if (_selectedApprovalAuthority != null && _selectedApprovalAuthority!.isNotEmpty) {
                            specParts.add(_selectedApprovalAuthority!);
                          }
                          if (_selectedConfigurations.isNotEmpty) {
                            specParts.add(_selectedConfigurations.join(', '));
                          }
                          if (_launchDateController.text.trim().isNotEmpty) {
                            specParts.add('Launched: ${_launchDateController.text.trim()}');
                          }
                          if (_saleSpecificationController.text.trim().isNotEmpty) {
                            specParts.add(_saleSpecificationController.text.trim());
                          }
                          final String? saleSpecification =
                              specParts.isNotEmpty ? specParts.join(' | ') : null;

                          final existingDraft = context.read<SalesBloc>().state.createSalesDataModel;
                          final draft = CreateSalesDataModel(
                            projectIdToEdit: widget.saleToEdit?.id ?? existingDraft?.projectIdToEdit,
                            propertyType: propertyType,
                            projectName: projectName,
                            rera: rera,
                            area: area,
                            areaUnit: areaUnit,
                            noOfUnits: noOfUnits,
                            noOfFloors: noOfFloors,
                            address: address,
                            city: city,
                            state: state,
                            latitude: latitude,
                            longitude: longitude,
                            publicFacilities: publicFacilities,
                            minPrice: minPrice,
                            maxPrice: maxPrice,
                            possessionDate: possessionDate,
                            description: description,
                            specifications: specifications,
                            saleSpecification: saleSpecification,
                            location: createPostState.selectedLocation,
                          );
                          context.read<SalesBloc>().add(
                            SalesEvent.updateSalesDetails(
                              createSalesDataModel: draft,
                            ),
                          );
                          context.push(
                            SalesProjectImagesDescriptionScreen.routeName,
                          );
                        }
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategorySpecificFields(String type, AppLocalizations l10n) {
    final lowerType = type.toLowerCase().trim();
    final bool isApartment = lowerType.contains('apartment');
    final bool isVilla = lowerType.contains('villa');
    final bool isPlot = lowerType.contains('plot') || lowerType.contains('land') || lowerType.contains('properties');
    final bool isCommercial = lowerType.contains('commercial');

    List<String> availableConfigs = [];
    if (isApartment) {
      availableConfigs = ['1 BHK', '2 BHK', '3 BHK', '4 BHK', '5+ BHK'];
    } else if (isVilla) {
      availableConfigs = ['2 BHK Villa', '3 BHK Villa', '4 BHK Villa', '5+ BHK Villa'];
    } else if (isCommercial) {
      availableConfigs = ['Office Space', 'Retail Shop', 'Showroom', 'Warehouse'];
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (isPlot) ...[
          CommonDropdownFormField<String>(
            label: 'Approval Authority',
            value: _selectedApprovalAuthority,
            items: const [
              DropdownMenuItem(value: 'HMDA Approved', child: Text('HMDA Approved')),
              DropdownMenuItem(value: 'DTCP Approved', child: Text('DTCP Approved')),
              DropdownMenuItem(value: 'RERA Approved', child: Text('RERA Approved')),
              DropdownMenuItem(value: 'Municipal Approved', child: Text('Municipal Approved')),
              DropdownMenuItem(value: 'Gram Panchayat Approved', child: Text('Gram Panchayat Approved')),
              DropdownMenuItem(value: 'Others', child: Text('Others')),
            ],
            onChanged: (val) {
              setState(() {
                _selectedApprovalAuthority = val;
              });
            },
          ),
          const SizedBox(height: 16),
        ] else if (isApartment || isVilla || isCommercial) ...[
          CommonDropdownFormField<String>(
            label: 'Construction / Project Status',
            value: _selectedProjectStatus,
            items: const [
              DropdownMenuItem(value: 'Under Construction', child: Text('Under Construction')),
              DropdownMenuItem(value: 'Ready to Move', child: Text('Ready to Move')),
              DropdownMenuItem(value: 'Pre-launch', child: Text('Pre-launch')),
              DropdownMenuItem(value: 'Newly Launched', child: Text('Newly Launched')),
            ],
            onChanged: (val) {
              setState(() {
                _selectedProjectStatus = val;
              });
            },
          ),
          const SizedBox(height: 16),
        ],
        if (availableConfigs.isNotEmpty) ...[
          Text(
            isCommercial ? 'Available Commercial Unit Types' : 'Available Configurations',
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: availableConfigs.map((config) {
              final isSelected = _selectedConfigurations.contains(config);
              return FilterChip(
                label: Text(config),
                selected: isSelected,
                selectedColor: Theme.of(context).primaryColor,
                backgroundColor: Colors.grey.shade100,
                labelStyle: TextStyle(
                  color: isSelected ? Colors.white : Colors.black87,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  fontSize: 13,
                ),
                onSelected: (selected) {
                  setState(() {
                    if (selected) {
                      _selectedConfigurations.add(config);
                    } else {
                      _selectedConfigurations.remove(config);
                    }
                  });
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 16),
        ],
      ],
    );
  }
}
