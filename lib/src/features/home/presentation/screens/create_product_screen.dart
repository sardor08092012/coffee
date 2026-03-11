import 'dart:io';

import 'package:coffee/src/core/const/colors/app_colors.dart';
import 'package:coffee/src/core/utils/color_print.dart';
import 'package:coffee/src/features/home/presentation/cubit/home_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';

class CreateProductScreen extends StatefulWidget {
  const CreateProductScreen({super.key});

  @override
  State<CreateProductScreen> createState() => _CreateProductScreenState();
}

class _CreateProductScreenState extends State<CreateProductScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  final TextEditingController _priceController = TextEditingController();

  final ImagePicker _picker = ImagePicker();
  XFile? _selectedImage;
  bool _isLoading = false;

  Future<void> _pickImage() async {
    try {
      final XFile? picked =
          await _picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
      if (picked != null) {
        setState(() {
          _selectedImage = picked;
        });
        printColor(
          '[CREATE] Image selected: ${picked.path}',
          'yellow',
        );
      }
    } catch (e) {
      printColor(
        '[CREATE] Error picking image: $e',
        'red',
      );
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final price = double.tryParse(_priceController.text.trim());
    if (price == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Narxni to‘g‘ri kiriting')),
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    final result = await context.read<HomeCubit>().createProduct(
          name: _nameController.text.trim(),
          description: _descriptionController.text.trim(),
          price: price,
          images:
              _selectedImage != null ? [File(_selectedImage!.path)] : const [],
        );

    result.either(
      (failure) {
        printColor(
          '[CREATE] Create product failed: ${failure.message}',
          'red',
        );
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(failure.message)),
        );
      },
      (product) {
        printColor(
          '[CREATE] Product created with id=${product.id}',
          'green',
        );
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Mahsulot muvaffaqiyatli yaratildi')),
        );
        Navigator.of(context).pop(true);
      },
    );

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Yangi mahsulot'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: 'Mahsulot nomi',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Nom majburiy';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _descriptionController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'Mahsulot tavsifi',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Tavsif majburiy';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'Narx (masalan: 1200000.00)',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Narx majburiy';
                    }
                    if (double.tryParse(value.trim()) == null) {
                      return 'Narx noto‘g‘ri formatda';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    ElevatedButton(
                      onPressed: _pickImage,
                      child: const Text('Rasm tanlash'),
                    ),
                    const SizedBox(width: 12),
                    if (_selectedImage != null)
                      Expanded(
                        child: Text(
                          _selectedImage!.name,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                    ),
                    onPressed: _isLoading ? null : _submit,
                    child: _isLoading
                        ? const CircularProgressIndicator(
                            valueColor: AlwaysStoppedAnimation<Color>(
                              Colors.white,
                            ),
                          )
                        : const Text('Yaratish'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

