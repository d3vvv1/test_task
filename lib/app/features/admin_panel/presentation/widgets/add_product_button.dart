import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:test_task/app/core/text_field_validator.dart';
import 'package:test_task/app/domain/product_repository.dart';

class AddProductWidget extends StatefulWidget {
  const AddProductWidget({super.key});

  @override
  State<AddProductWidget> createState() => _AddProductWidgetState();
}

class _AddProductWidgetState extends State<AddProductWidget> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _quantityController = TextEditingController();
  final _expansibleController = ExpansibleController();

  XFile? _image;

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    final image = await _picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        _image = image;
      });
    }
  }

  void _submit(ProductRepository repository) {
    if (_formKey.currentState != null) {
      if (!_formKey.currentState!.validate()) {
        return;
      }
    }
    repository.addProduct(
      name: _nameController.text,
      price: double.parse(_priceController.text),
      quantity: int.parse(_quantityController.text),
      imagePath: _image?.path,
    );
    _nameController.clear();
    _priceController.clear();
    _quantityController.clear();
    setState(() {
      _image = null;
    });
    _expansibleController.collapse();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ExpansionTile(
        controller: _expansibleController,
        title: const Text("Добавить товар"),
        childrenPadding: const EdgeInsets.all(16),
        children: [
          Form(
            key: _formKey,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            child: Column(
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: const InputDecoration(
                    labelText: "Название товара",
                  ),
                  validator: TextFieldValidator.validateName,
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _priceController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Цена"),
                  validator: TextFieldValidator.validatePrice,
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _quantityController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(labelText: "Количество"),
                  validator: TextFieldValidator.validateQuantity,
                ),

                const SizedBox(height: 20),

                FilledButton.icon(
                  onPressed: _pickImage,
                  icon: const Icon(Icons.image),
                  label: const Text("Выбрать изображение"),
                ),

                const SizedBox(height: 12),

                if (_image != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(File(_image!.path), height: 150),
                  ),

                const SizedBox(height: 20),

                Consumer(
                  builder:
                      (BuildContext context, WidgetRef ref, Widget? child) {
                        final repository = ref.read(
                          productRepositoryProvider.notifier,
                        );
                        return SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: () {
                              _submit(repository);
                            },
                            child: const Text("Добавить"),
                          ),
                        );
                      },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
