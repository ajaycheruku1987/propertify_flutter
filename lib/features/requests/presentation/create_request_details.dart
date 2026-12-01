import 'dart:io';
import 'package:flutter/material.dart';
import 'package:propertify/utils/custom_toast.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:propertify/l10n/app_localizations.dart';
import 'package:propertify/features/home/bloc/home_bloc.dart';
import 'package:propertify/features/requests/bloc/requests_bloc.dart';
import 'package:propertify/core/constants/app_categories.dart';
import 'package:propertify/utils/string_extensions.dart';

import '../../../utils/common_widgets/common_textfield.dart';
import '../../../utils/common_widgets/common_custom_button.dart';
import '../../create_post/presentation/widgets/address_input.dart';
import 'widgets/request_category_selector.dart';

class CreateRequestDetails extends StatefulWidget {
  static const String routeName = '/create-request-details';

  final String? categoryType;

  const CreateRequestDetails({super.key, this.categoryType});

  @override
  State<CreateRequestDetails> createState() => _CreateRequestDetailsState();
}

class _CreateRequestDetailsState extends State<CreateRequestDetails> {
  // Controllers for form fields
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _budgetController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  String _state = '';
  String _city = '';

  // Selected values
  String? _selectedRequestCategory;
  // bool _acceptPolicies = false;

  // Form key for validation
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  // Request categories
  final List<Map<String, dynamic>> _requestCategories = AppCategories.requestCategories;

  late final List<Map<String, dynamic>> _loanAndInteriorCategories = [
    if (!Platform.isIOS) AppCategories.loanAndInteriorCategories[0],
    AppCategories.loanAndInteriorCategories[1],
  ];

  @override
  initState() {
    super.initState();
    if (Platform.isIOS && widget.categoryType == 'Loan') {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final l10n = AppLocalizations.of(context)!;
        Navigator.pop(context);
        CustomToast.showErrorToast(msg: l10n.homeLoansNotSupportedIos);
      });
    }
    if (widget.categoryType != null) {
      _selectedRequestCategory = widget.categoryType;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _budgetController.dispose();
    _addressController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F4FF),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          l10n.createRequest,
          style: const TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title Field
              CommonTextFormField(
                controller: _titleController,
                label: l10n.title,
                hintText: l10n.enterRequestTitle,
                textCapitalization: TextCapitalization.sentences,
                isRequired: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.pleaseEnterTitle;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Request Category Section
              RequestCategorySelector(
                categories: widget.categoryType != null
                    ? _loanAndInteriorCategories
                    : _requestCategories,

                selectedPropertyType: _selectedRequestCategory,
                onPropertyTypeChanged: (propertyType) {
                  setState(() {
                    _selectedRequestCategory = propertyType;
                  });
                },
              ),
              const SizedBox(height: 24),

              // Address Input
              AddressInput(
                controller: _addressController,
                onLocationSelected: (locationData) {
                  // Handle location selection if needed
                  final address = locationData['address'] as String;
                  final state = locationData['state'] as String;
                  final city = locationData['city'] as String;
                  final latitude = double.parse(locationData['lat'] as String);
                  final longitude = double.parse(
                    locationData['long'] as String,
                  );
                  setState(() {
                    _addressController.text = address;
                    _state = state;
                    _city = city;
                  });
                },
              ),
              const SizedBox(height: 20),

              // Description Field
              CommonTextFormField(
                controller: _descriptionController,
                label: l10n.description,
                hintText: l10n.enterRequestDescription,
                textCapitalization: TextCapitalization.sentences,
                keyboardType: TextInputType.multiline,
                maxlines: 4,
                isRequired: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.pleaseEnterDescription;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              // Budget Price Field
              CommonTextFormField(
                controller: _budgetController,
                label: l10n.budgetPrice,
                hintText: l10n.enterBudgetPrice,
                keyboardType: TextInputType.number,
                textInputFormatter: [FilteringTextInputFormatter.digitsOnly],
                isRequired: true,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return l10n.pleaseEnterBudgetPrice;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 32),

              // Next Button
              SizedBox(
                width: double.infinity,
                child: CommonCustomButton(
                  onTap: () {
                    if (_formKey.currentState!.validate() &&
                        _selectedRequestCategory != null &&
                        _addressController.text.isNotEmpty &&
                        _descriptionController.text.isNotEmpty &&
                        _budgetController.text.isNotEmpty &&
                        _titleController.text.isNotEmpty) {
                      // Handle form submission
                      _submitRequest();
                    } else {
                      // Show validation errors
                      _showValidationError(l10n);
                    }
                  },
                  buttonLabel: l10n.next,
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdownField({
    String? label,
    String? value,
    required List<String> items,
    required String hintText,
    required ValueChanged<String?> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (label != null) ...[
          Text(
            label,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),
        ],
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: Colors.grey.shade50,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade300, width: 1),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: value,
              hint: Text(
                hintText,
                style: TextStyle(color: Colors.grey.shade600, fontSize: 16),
              ),
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
              style: const TextStyle(fontSize: 16, color: Colors.black87),
              items: items.map((String item) {
                return DropdownMenuItem<String>(value: item, child: Text(item));
              }).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  void _submitRequest() async {
    // Validate the form
    if (_formKey.currentState!.validate() &&
        _selectedRequestCategory != null &&
        _addressController.text.isNotEmpty &&
        _descriptionController.text.isNotEmpty &&
        _budgetController.text.isNotEmpty &&
        _titleController.text.isNotEmpty) {
      // Handle form submission
      context.read<RequestsBloc>().add(
        RequestsEvent.createRequest(
          title: _titleController.text.trim().capitalize(),
          category: _selectedRequestCategory!,
          state: _state,
          city: _city,
          address: _addressController.text,
          budget: int.parse(_budgetController.text),
          description: _descriptionController.text.trim().capitalize(),
          termsAgreed: true,
          latitude: context.read<HomeBloc>().state.currentLat,
          longitude: context.read<HomeBloc>().state.currentLng,
        ),
      );
    }

    // Navigate back or to next screen
    Navigator.pop(context);
  }

  void _showValidationError(AppLocalizations l10n) {
    String errorMessage = '';

    if (_titleController.text.isEmpty) {
      errorMessage = l10n.pleaseEnterTitle;
    } else if (_selectedRequestCategory == null) {
      errorMessage = l10n.pleaseSelectCategory;
    } else if (_addressController.text.isEmpty) {
      errorMessage = l10n.pleaseEnterAddress;
    } else if (_descriptionController.text.isEmpty) {
      errorMessage = l10n.pleaseEnterDescription;
    } else if (_budgetController.text.isEmpty) {
      errorMessage = l10n.pleaseEnterBudgetPrice;
    }

    if (errorMessage.isNotEmpty) {
      CustomToast.showErrorToast(msg: errorMessage);
    }
  }
}
