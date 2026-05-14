import 'package:flutter/services.dart';

/// Restricts number input to an inclusive grade range.
///
/// Empty input is allowed so form fields can still be cleared by the user.
class GradeRangeInputFormatter extends TextInputFormatter {
  final int min;
  final int max;

  const GradeRangeInputFormatter({
    this.min = 1,
    this.max = 100,
  });

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final String text = newValue.text;
    if (text.isEmpty) {
      return newValue;
    }

    final int? parsedValue = int.tryParse(text);
    if (parsedValue == null || parsedValue < min || parsedValue > max) {
      return oldValue;
    }

    return newValue;
  }
}

String? validateHousePlot(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'House/Plot Number is required';
  }
  final pattern = RegExp(r'^[A-Za-z0-9 ,.\-#/]+$');
  if (!pattern.hasMatch(value.trim())) {
    return 'Only letters, numbers & ( . - # / , ) are allowed';
  }
  return null;
}

String? validateUsername(String? value) {
  if (value == null || value.isEmpty) {
    return 'Please enter username';
  }
  return null;
}

String? validateFullName(String? value) {
  final trimmed = value?.trim() ?? '';
  if (trimmed.isEmpty) {
    return 'Please enter full name';
  }
  if (_effectiveLength(trimmed) > 30) {
    return 'Full name must be at most 30 characters';
  }
  if (!RegExp(r'^[A-Za-z ]+$').hasMatch(trimmed)) {
    return 'Only letters and spaces allowed';
  }
  return null;
}

String? validateCountry(String? value) {
  if (value == null || value.isEmpty) {
    return 'Please select country';
  }
  return null;
}

String? validateAddressLine1(String? value) {
  if (value == null || value.isEmpty) {
    return 'Please enter address';
  }
  return null;
}

String? validateCity(String? value) {
  if (value == null || value.isEmpty) {
    return 'Please enter city';
  }
  return null;
}

String? validatePostcode(String? value) {
  if (value == null || value.isEmpty) {
    return 'Please enter postcode';
  }
  return null;
}

String? requiredValidator(String? value) {
  if (value == null || value.trim().isEmpty) {
    return 'This field is required';
  }
  return null;
}

String? priceLengthValidator(String? value) {
  if (value == null || value.isEmpty) {
    return 'Price is required';
  }
  final regex = RegExp(r'^\d{3,10}$');
  if (!regex.hasMatch(value)) {
    return '3 to 10 digits allowed';
  }
  return null;
}

String? emailValidator(String? value) {
  final trimmed = value?.trim() ?? '';
  if (trimmed.isEmpty) {
    return 'Please enter an email';
  }
  if (!RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$').hasMatch(trimmed)) {
    return 'Please enter a valid email address';
  }
  return null;
}
String? validatePassword(String? value) {
  if (value == null || value.isEmpty) {
    return 'Please enter password';
  }
  return null;
}

String? validatePhoneNumber(String? value) {
  if (value == null || value.isEmpty) {
    return 'Phone number is required';
  }

  if (value.isNotEmpty && !value.startsWith('03')) {
    return 'Phone number must start with 03';
  }

  if (value.length > 11) {
    return 'Phone number must be 11 digits';
  }

  if (!RegExp(r'^\d*$').hasMatch(value)) {
    return 'Phone number must contain only digits';
  }

  if (value.length == 11) {
    return null;
  }

  return null;
}

String? validateBio(String? value) {
  if (value == null) {
    return null;
  }
  if (_effectiveLength(value.trim()) > 150) {
    return 'Bio must be at most 150 characters';
  }
  return null;
}

String? validateDescription(String? value) {
  final trimmed = value?.trim() ?? '';
  if (trimmed.isEmpty) {
    return 'Description is required';
  }
  if (_effectiveLength(trimmed) > 300) {
    return 'Description must be at most 300 characters';
  }
  return null;
}

String? validatePostDescription(String? value) {
  final trimmed = value?.trim() ?? '';
  if (trimmed.isEmpty) {
    return 'Description is required';
  }
  if (_effectiveLength(trimmed) > 500) {
    return 'Description must be at most 500 characters';
  }
  return null;
}

int _effectiveLength(String input) {
  final withoutEmojis = input.replaceAll(_emojiRegex, '');
  return withoutEmojis.runes.length;
}

final RegExp _emojiRegex = RegExp(
  r'[\u{1F000}-\u{1FFFF}\u{2600}-\u{27BF}\u{FE0F}\u{200D}]',
  unicode: true,
);
