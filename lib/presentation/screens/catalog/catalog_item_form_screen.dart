import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../domain/entities/catalog_item.dart';
import '../../../../domain/entities/enums.dart';
import '../../blocs/catalog/catalog_item_form/catalog_item_form_bloc.dart';
import '../../blocs/catalog/catalog_item_form/catalog_item_form_event.dart';
import '../../blocs/catalog/catalog_item_form/catalog_item_form_state.dart';

/// Screen for creating or editing a Catalog Item.
/// Uses BLoC to manage state and dynamically render API blueprints.
class CatalogItemFormScreen extends StatefulWidget {
  final CatalogItem? item; // If null, the form is in Create mode.

  const CatalogItemFormScreen({super.key, this.item});

  @override
  State<CatalogItemFormScreen> createState() => _CatalogItemFormScreenState();
}

class _CatalogItemFormScreenState extends State<CatalogItemFormScreen> {
  final _formKey = GlobalKey<FormState>();

  // Bulletproof dynamic form requires TextEditingControllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _itemCodeController = TextEditingController();
  final TextEditingController _photoUrlController = TextEditingController();
  final TextEditingController _purchasePriceController =
      TextEditingController();
  final TextEditingController _sellPriceController = TextEditingController();
  final TextEditingController _tagController = TextEditingController();

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    context.read<CatalogItemFormBloc>().add(
      CatalogItemFormInitialized(item: widget.item),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _itemCodeController.dispose();
    _photoUrlController.dispose();
    _purchasePriceController.dispose();
    _sellPriceController.dispose();
    _tagController.dispose();
    super.dispose();
  }

  void _saveForm() {
    if (_formKey.currentState?.validate() ?? false) {
      FocusScope.of(context).unfocus();
      setState(() => _isSaving = true);
      context.read<CatalogItemFormBloc>().add(CatalogItemFormSubmitted());
    }
  }

  void _addTag(List<String> currentTags) {
    final text = _tagController.text.trim();
    if (text.isNotEmpty && !currentTags.contains(text)) {
      final newTags = List<String>.from(currentTags)..add(text);
      context.read<CatalogItemFormBloc>().add(
        CatalogItemFormTagsChanged(newTags),
      );
      _tagController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.item != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing ? 'Edit Item' : 'Create Item',
          style: const TextStyle(fontSize: 18),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.check),
            onPressed: _saveForm,
            tooltip: 'Save',
          ),
        ],
      ),
      body: BlocConsumer<CatalogItemFormBloc, CatalogItemFormState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          // Sync BLoC state to text controllers if updated programmatically (Initial load or API Fetch)
          if (state.status == CatalogItemFormStatus.success && !_isSaving) {
            if (_nameController.text != state.name) {
              _nameController.text = state.name;
            }
            if (_itemCodeController.text != (state.itemCode ?? '')) {
              _itemCodeController.text = state.itemCode ?? '';
            }
            if (_photoUrlController.text != (state.photoUrl ?? '')) {
              _photoUrlController.text = state.photoUrl ?? '';
            }
            if (_purchasePriceController.text !=
                (state.defaultPurchasePrice?.toString() ?? '')) {
              _purchasePriceController.text =
                  state.defaultPurchasePrice?.toString() ?? '';
            }
            if (_sellPriceController.text !=
                (state.defaultSellPrice?.toString() ?? '')) {
              _sellPriceController.text =
                  state.defaultSellPrice?.toString() ?? '';
            }
          }

          // Handle Errors
          if (state.status == CatalogItemFormStatus.failure &&
              state.errorMessage != null) {
            setState(() => _isSaving = false);
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: Colors.red,
              ),
            );
          }
          // Handle successful save
          else if (state.status == CatalogItemFormStatus.success && _isSaving) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Saved successfully.')),
            );
            context.pop();
          }
        },
        builder: (context, state) {
          if (state.status == CatalogItemFormStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildSectionTitle('Basic Information'),
                    _buildTextField(
                      label: 'Name *',
                      controller: _nameController,
                      onChanged: (val) => context
                          .read<CatalogItemFormBloc>()
                          .add(CatalogItemFormNameChanged(val)),
                      validator: (val) => val == null || val.trim().isEmpty
                          ? 'Name is required'
                          : null,
                    ),
                    const SizedBox(height: 16),
                    _buildTextField(
                      label: 'Item Code (Optional)',
                      controller: _itemCodeController,
                      onChanged: (val) => context
                          .read<CatalogItemFormBloc>()
                          .add(CatalogItemFormCodeChanged(val)),
                    ),
                    const SizedBox(height: 16),
                    _buildTextField(
                      label: 'Photo URL (Optional)',
                      controller: _photoUrlController,
                      onChanged: (val) => context
                          .read<CatalogItemFormBloc>()
                          .add(CatalogItemFormPhotoUrlChanged(val)),
                    ),
                    const Divider(height: 48),

                    _buildSectionTitle('Tags'),
                    _buildTagsInput(state.tags),
                    const Divider(height: 48),

                    _buildSectionTitle('Finance (Defaults)'),
                    Row(
                      children: [
                        Expanded(
                          child: _buildNumberField(
                            label: 'Purchase Price',
                            controller: _purchasePriceController,
                            onChanged: (val) {
                              context.read<CatalogItemFormBloc>().add(
                                CatalogItemFormPricesChanged(
                                  defaultPurchasePrice: val,
                                  defaultSellPrice: state.defaultSellPrice,
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildNumberField(
                            label: 'Sell Price',
                            controller: _sellPriceController,
                            onChanged: (val) {
                              context.read<CatalogItemFormBloc>().add(
                                CatalogItemFormPricesChanged(
                                  defaultPurchasePrice:
                                      state.defaultPurchasePrice,
                                  defaultSellPrice: val,
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                    const Divider(height: 48),

                    _buildSectionTitle('API Link (Rebrickable)'),
                    const Padding(
                      padding: EdgeInsets.only(bottom: 16.0),
                      child: Text(
                        'Provide these parameters to link this item to the external database for auto-syncing.',
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                    ),
                    ..._buildDynamicBlueprints(state),

                    // FIXED: This button now triggers the actual fetch event
                    if (state.dynamicApiParams.isNotEmpty)
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0, bottom: 24.0),
                        child: OutlinedButton.icon(
                          onPressed: () {
                            // Close keyboard before fetching
                            FocusScope.of(context).unfocus();
                            context.read<CatalogItemFormBloc>().add(
                              CatalogItemFormFetchDetailsRequested(),
                            );
                          },
                          icon: const Icon(Icons.cloud_download_outlined),
                          label: const Text('Fetch API Details'),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // ==========================================
  // WIDGET BUILDERS
  // ==========================================

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.bold,
          color: Colors.black87,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    required Function(String) onChanged,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        isDense: true,
        border: const OutlineInputBorder(),
      ),
      onChanged: onChanged,
      validator: validator,
    );
  }

  Widget _buildNumberField({
    required String label,
    required TextEditingController controller,
    required Function(int?) onChanged,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      decoration: InputDecoration(
        labelText: label,
        isDense: true,
        border: const OutlineInputBorder(),
      ),
      onChanged: (val) {
        final parsed = int.tryParse(val);
        onChanged(parsed);
      },
    );
  }

  Widget _buildTagsInput(List<String> tags) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _tagController,
                decoration: const InputDecoration(
                  labelText: 'Add a tag',
                  isDense: true,
                  border: OutlineInputBorder(),
                ),
                onSubmitted: (_) => _addTag(tags),
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.add_circle),
              color: Theme.of(context).primaryColor,
              onPressed: () => _addTag(tags),
            ),
          ],
        ),
        if (tags.isNotEmpty) ...[
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: tags.map((tag) {
              return InputChip(
                label: Text(tag),
                onDeleted: () {
                  final newTags = List<String>.from(tags)..remove(tag);
                  context.read<CatalogItemFormBloc>().add(
                    CatalogItemFormTagsChanged(newTags),
                  );
                },
              );
            }).toList(),
          ),
        ],
      ],
    );
  }

  List<Widget> _buildDynamicBlueprints(CatalogItemFormState state) {
    if (state.blueprints.isEmpty) {
      return [
        const Text(
          'No API parameters available.',
          style: TextStyle(color: Colors.grey),
        ),
      ];
    }

    return state.blueprints.map((bp) {
      final currentValue = state.dynamicApiParams[bp.id];

      if (bp.type == ApiParameterType.dropdown && bp.options != null) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: DropdownButtonFormField<String>(
            value: currentValue,
            decoration: InputDecoration(
              labelText: bp.label,
              isDense: true,
              border: const OutlineInputBorder(),
            ),
            items: bp.options!.entries.map((entry) {
              return DropdownMenuItem(
                value: entry.key,
                child: Text(entry.value),
              );
            }).toList(),
            onChanged: (val) {
              if (val != null) {
                context.read<CatalogItemFormBloc>().add(
                  CatalogItemFormApiParameterChanged(bp.id, val),
                );
              }
            },
          ),
        );
      } else {
        return Padding(
          padding: const EdgeInsets.only(bottom: 16.0),
          child: TextFormField(
            // initialValue works safely here because it's re-created entirely on blueprint change
            initialValue: currentValue,
            decoration: InputDecoration(
              labelText: bp.label,
              isDense: true,
              border: const OutlineInputBorder(),
            ),
            onChanged: (val) {
              context.read<CatalogItemFormBloc>().add(
                CatalogItemFormApiParameterChanged(bp.id, val.trim()),
              );
            },
          ),
        );
      }
    }).toList();
  }
}
