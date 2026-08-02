class TextFieldValidator {
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Введите название товара';
    }
    return null;
  }

  static String? validatePrice(String? value) {
    if (value == null || value.isEmpty) {
      return 'Введите цену';
    }
    final parsed = double.tryParse(value.replaceAll(',', '.'));
    if (parsed == null) {
      return 'Цена должна быть числом';
    }
    if (parsed <= 0) {
      return 'Цена должна быть больше нуля';
    }
    return null;
  }

  static String? validateQuantity(String? value) {
    if (value == null || value.isEmpty) {
      return 'Введите количество';
    }
    final parsed = int.tryParse(value);
    if (parsed == null) {
      return 'Количество должно быть целым числом';
    }
    if (parsed < 0) {
      return 'Количество не может быть отрицательным';
    }
    return null;
  }
}
