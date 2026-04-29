import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pollo/core/helpers/locale_keys.dart';
import 'package:pollo/core/helpers/validation/regex_validation.dart';

class AppValidator {
  /// Empty field
  static String? validateEmptyField(BuildContext context, String? value) {
    if (value == null || value.trim().isEmpty) {
      return context.tr(LocaleKeys.fieldCannotBeEmpty);
    }
    return null;
  }

  /// Email
  static String? validateEmail(BuildContext context, String? value) {
    final v = value?.trim();

    if (v == null || v.isEmpty) {
      return context.tr(LocaleKeys.fieldCannotBeEmpty);
    }

    if (!RegexValidations.isEmailValid(v)) {
      return context.tr(LocaleKeys.enterValidEmail);
    }

    return null;
  }

  /// Password
  static String? validatePassword(BuildContext context, String? value) {
    final v = value?.trim();

    if (v == null || v.isEmpty) {
      return context.tr(LocaleKeys.fieldCannotBeEmpty);
    }

    if (v.length < 6) {
      return "Password must be at least 6 characters";
    }

    return null;
  }

  /// Phone
  static String? validatePhone(BuildContext context, String? value) {
    final v = value?.trim();

    if (v == null || v.isEmpty) {
      return context.tr(LocaleKeys.fieldCannotBeEmpty);
    }

    if (v.length < 10) {
      return "Enter valid phone number";
    }

    return null;
  }
}
