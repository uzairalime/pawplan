import 'package:freezed_annotation/freezed_annotation.dart';

part 'invite_validation.freezed.dart';

part 'invite_validation.g.dart';

@freezed
abstract class InviteValidation with _$InviteValidation {
  const factory InviteValidation({
    required bool valid,
    String? name,
    String? email,
    String? role,
    String? schoolName,
    String? expiresAt,
  }) = _InviteValidation;

  factory InviteValidation.fromJson(Map<String, dynamic> json) =>
      _$InviteValidationFromJson(json);
}
