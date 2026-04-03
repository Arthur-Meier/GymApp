abstract final class InputValidators {
  static String? requiredField(
    String? value, {
    required String fieldName,
  }) {
    if (value == null || value.trim().isEmpty) {
      return 'Informe $fieldName.';
    }
    return null;
  }

  static String? email(String? value) {
    if (requiredField(value, fieldName: 'um e-mail') case final error?) {
      return error;
    }

    final emailRegex = RegExp(
      r'^[A-Z0-9._%+-]+@[A-Z0-9.-]+\.[A-Z]{2,}$',
      caseSensitive: false,
    );

    if (!emailRegex.hasMatch(value!.trim())) {
      return 'Digite um e-mail válido.';
    }

    return null;
  }

  static String? password(String? value) {
    if (requiredField(value, fieldName: 'uma senha') case final error?) {
      return error;
    }

    if (value!.trim().length < 6) {
      return 'A senha precisa ter pelo menos 6 caracteres.';
    }

    return null;
  }

  static String? positiveNumber(
    String? value, {
    required String fieldName,
  }) {
    if (requiredField(value, fieldName: fieldName) case final error?) {
      return error;
    }

    final parsed = num.tryParse(value!.replaceAll(',', '.'));
    if (parsed == null || parsed <= 0) {
      return 'Digite um valor válido para $fieldName.';
    }

    return null;
  }
}
