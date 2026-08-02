import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:test_task/app/domain/product_repository.dart';

class AddProductWidget extends StatefulWidget {
  const AddProductWidget({super.key});

  @override
  State<AddProductWidget> createState() => _AddProductWidgetState();
}

class _AddProductWidgetState extends State<AddProductWidget> {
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

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ExpansionTile(
        controller: _expansibleController,
        title: const Text("Добавить товар"),
        childrenPadding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _nameController,
            decoration: const InputDecoration(labelText: "Название товара"),
          ),

          const SizedBox(height: 16),

          TextField(
            controller: _priceController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: "Цена"),
          ),

          const SizedBox(height: 16),

          TextField(
            controller: _quantityController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: "Количество"),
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
            builder: (BuildContext context, WidgetRef ref, Widget? child) {
              final repository = ref.read(productRepositoryProvider.notifier);
              return SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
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
                  },
                  child: const Text("Добавить"),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
