import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class AddClientModalWidget extends StatefulWidget {
  final Map<String, dynamic>? client;
  final Function(Map<String, dynamic>) onClientAdded;

  const AddClientModalWidget({
    super.key,
    this.client,
    required this.onClientAdded,
  });

  @override
  State<AddClientModalWidget> createState() => _AddClientModalWidgetState();
}

class _AddClientModalWidgetState extends State<AddClientModalWidget> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _companyController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.client != null) {
      _nameController.text = widget.client!['name'] as String;
      _companyController.text = widget.client!['company'] as String;
      _emailController.text = widget.client!['email'] as String;
      _phoneController.text = widget.client!['phone'] as String;
      _addressController.text = widget.client!['address'] as String;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _companyController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  void _saveClient() {
    if (_formKey.currentState!.validate()) {
      final clientData = {
        'name': _nameController.text.trim(),
        'company': _companyController.text.trim(),
        'email': _emailController.text.trim(),
        'phone': _phoneController.text.trim(),
        'address': _addressController.text.trim(),
      };
      widget.onClientAdded(clientData);
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isEditing = widget.client != null;

    return Container(
      height: 90.h,
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(
                  color: theme.colorScheme.outline.withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                IconButton(
                  icon: CustomIconWidget(
                    iconName: 'close',
                    color: theme.colorScheme.onSurface,
                    size: 24,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
                SizedBox(width: 2.w),
                Expanded(
                  child: Text(
                    isEditing ? 'Edit Client' : 'Add New Client',
                    style: theme.textTheme.titleLarge,
                  ),
                ),
                ElevatedButton(
                  onPressed: _saveClient,
                  child: Text(isEditing ? 'Update' : 'Save'),
                ),
              ],
            ),
          ),

          // Form
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Name field (required)
                    Text('Client Name *', style: theme.textTheme.titleSmall),
                    SizedBox(height: 1.h),
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(
                        hintText: 'Enter client name',
                        prefixIcon: Icon(Icons.person_outline),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Client name is required';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 2.h),

                    // Company field
                    Text('Company', style: theme.textTheme.titleSmall),
                    SizedBox(height: 1.h),
                    TextFormField(
                      controller: _companyController,
                      decoration: const InputDecoration(
                        hintText: 'Enter company name',
                        prefixIcon: Icon(Icons.business_outlined),
                      ),
                    ),
                    SizedBox(height: 2.h),

                    // Email field (required)
                    Text('Email *', style: theme.textTheme.titleSmall),
                    SizedBox(height: 1.h),
                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                        hintText: 'Enter email address',
                        prefixIcon: Icon(Icons.email_outlined),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Email is required';
                        }
                        final emailRegex = RegExp(
                          r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                        );
                        if (!emailRegex.hasMatch(value.trim())) {
                          return 'Enter a valid email address';
                        }
                        return null;
                      },
                    ),
                    SizedBox(height: 2.h),

                    // Phone field
                    Text('Phone', style: theme.textTheme.titleSmall),
                    SizedBox(height: 1.h),
                    TextFormField(
                      controller: _phoneController,
                      keyboardType: TextInputType.phone,
                      decoration: const InputDecoration(
                        hintText: 'Enter phone number',
                        prefixIcon: Icon(Icons.phone_outlined),
                      ),
                    ),
                    SizedBox(height: 2.h),

                    // Address field
                    Text('Address', style: theme.textTheme.titleSmall),
                    SizedBox(height: 1.h),
                    TextFormField(
                      controller: _addressController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        hintText: 'Enter full address',
                        prefixIcon: Icon(Icons.location_on_outlined),
                        alignLabelWithHint: true,
                      ),
                    ),
                    SizedBox(height: 3.h),

                    // Required fields note
                    Row(
                      children: [
                        CustomIconWidget(
                          iconName: 'info_outline',
                          color: theme.colorScheme.onSurfaceVariant,
                          size: 16,
                        ),
                        SizedBox(width: 2.w),
                        Text(
                          '* Required fields',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
