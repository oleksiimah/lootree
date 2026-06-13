import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../domain/entities/enums.dart';
import '../../blocs/inventory/inventory_item_form/inventory_item_form_bloc.dart';
import '../../blocs/inventory/inventory_item_form/inventory_item_form_event.dart';
import '../../blocs/inventory/inventory_item_form/inventory_item_form_state.dart';
import '../../widgets/common/item_detail_header_card.dart';

/// Screen for creating or editing an Inventory Item.
class InventoryItemFormScreen extends StatefulWidget {
  final int? inventoryId; // If provided, we are editing an existing item
  final int? catalogId; // Required if creating a new item
  final int? collectionId;
  final int? parentId;

  const InventoryItemFormScreen({
    super.key,
    this.inventoryId,
    this.catalogId,
    this.collectionId,
    this.parentId,
  });

  @override
  State<InventoryItemFormScreen> createState() =>
      _InventoryItemFormScreenState();
}

class _InventoryItemFormScreenState extends State<InventoryItemFormScreen> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _quantityController = TextEditingController();
  final TextEditingController _purchasePriceController =
      TextEditingController();
  final TextEditingController _sellPriceController = TextEditingController();
  final TextEditingController _notesController = TextEditingController();

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    context.read<InventoryItemFormBloc>().add(
      InventoryItemFormInitialized(
        inventoryId: widget.inventoryId,
        catalogId: widget.catalogId,
        collectionId: widget.collectionId,
        parentId: widget.parentId,
      ),
    );
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _purchasePriceController.dispose();
    _sellPriceController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  void _saveForm() {
    if (_formKey.currentState?.validate() ?? false) {
      FocusScope.of(context).unfocus();
      setState(() => _isSaving = true);
      context.read<InventoryItemFormBloc>().add(InventoryItemFormSubmitted());
    }
  }

  String _getStatusText(LifecycleStatus status) {
    switch (status) {
      case LifecycleStatus.inTransit:
        return 'In Transit';
      case LifecycleStatus.inStock:
        return 'In Stock';
      case LifecycleStatus.forSale:
        return 'For Sale';
      case LifecycleStatus.reserved:
        return 'Reserved';
      case LifecycleStatus.sold:
        return 'Sold';
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.inventoryId != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          isEditing ? 'Edit Inventory Item' : 'Add to Inventory',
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
      body: BlocConsumer<InventoryItemFormBloc, InventoryItemFormState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          // Sync BLoC state to text controllers on initial successful load
          if (state.status == InventoryItemFormStatus.success && !_isSaving) {
            if (_quantityController.text != state.quantity.toString()) {
              _quantityController.text = state.quantity.toString();
            }
            if (_purchasePriceController.text !=
                (state.actualPurchasePrice?.toString() ?? '')) {
              _purchasePriceController.text =
                  state.actualPurchasePrice?.toString() ?? '';
            }
            if (_sellPriceController.text !=
                (state.actualSellPrice?.toString() ?? '')) {
              _sellPriceController.text =
                  state.actualSellPrice?.toString() ?? '';
            }
            if (_notesController.text != state.conditionNotes) {
              _notesController.text = state.conditionNotes;
            }
          }

          // Handle Errors
          if (state.status == InventoryItemFormStatus.failure &&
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
          else if (state.status == InventoryItemFormStatus.success &&
              _isSaving) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Saved successfully.')),
            );
            context.pop();
          }
        },
        builder: (context, state) {
          if (state.status == InventoryItemFormStatus.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          return SafeArea(
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Read-Only Catalog Preview Header
                    if (state.catalogItem != null)
                      ItemDetailHeaderCard(
                        title: state.catalogItem!.name,
                        itemCode: state.catalogItem!.itemCode,
                        imageUrl: state.catalogItem!.photoUrl,
                        tags: state.catalogItem!.tags,
                        newPrice: state.catalogItem!.newPrice,
                        usedPrice: state.catalogItem!.usedPrice,
                        isArchived: state.catalogItem!.isArchived,
                      ),

                    const SizedBox(height: 16),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _buildSectionTitle('Tracking'),

                          _buildNumberField(
                            label: 'Quantity *',
                            controller: _quantityController,
                            onChanged: (val) {
                              context.read<InventoryItemFormBloc>().add(
                                InventoryItemFormQuantityChanged(val ?? 1),
                              );
                            },
                            validator: (val) {
                              if (val == null || val.isEmpty)
                                return 'Quantity is required';
                              if (int.tryParse(val) == null ||
                                  int.parse(val) < 1) {
                                return 'Must be at least 1';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 16),

                          Row(
                            children: [
                              Expanded(
                                child: _buildNumberField(
                                  label: 'Purchase Price',
                                  controller: _purchasePriceController,
                                  onChanged: (val) {
                                    context.read<InventoryItemFormBloc>().add(
                                      InventoryItemFormPricesChanged(
                                        actualPurchasePrice: val,
                                        actualSellPrice: state.actualSellPrice,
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
                                    context.read<InventoryItemFormBloc>().add(
                                      InventoryItemFormPricesChanged(
                                        actualPurchasePrice:
                                            state.actualPurchasePrice,
                                        actualSellPrice: val,
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          _buildStatusDropdown(state),
                          const SizedBox(height: 16),

                          TextFormField(
                            controller: _notesController,
                            maxLines: 4,
                            decoration: const InputDecoration(
                              labelText: 'Condition & Notes',
                              alignLabelWithHint: true,
                              border: OutlineInputBorder(),
                            ),
                            onChanged: (val) {
                              context.read<InventoryItemFormBloc>().add(
                                InventoryItemFormNotesChanged(val),
                              );
                            },
                          ),

                          const SizedBox(height: 48),
                        ],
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

  Widget _buildNumberField({
    required String label,
    required TextEditingController controller,
    required Function(int?) onChanged,
    String? Function(String?)? validator,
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
      validator: validator,
    );
  }

  Widget _buildStatusDropdown(InventoryItemFormState state) {
    return DropdownButtonFormField<LifecycleStatus>(
      value: state.lifecycleStatus,
      decoration: const InputDecoration(
        labelText: 'Status',
        isDense: true,
        border: OutlineInputBorder(),
      ),
      items: [
        const DropdownMenuItem<LifecycleStatus>(
          value: null,
          child: Text('None'),
        ),
        ...LifecycleStatus.values.map((status) {
          return DropdownMenuItem(
            value: status,
            child: Text(_getStatusText(status)),
          );
        }),
      ],
      onChanged: (val) {
        context.read<InventoryItemFormBloc>().add(
          InventoryItemFormStatusChanged(val),
        );
      },
    );
  }
}
