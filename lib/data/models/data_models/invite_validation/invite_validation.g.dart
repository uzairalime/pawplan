// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invite_validation.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InviteValidation _$InviteValidationFromJson(Map<String, dynamic> json) =>
    _InviteValidation(
      valid: json['valid'] as bool,
      name: json['name'] as String?,
      email: json['email'] as String?,
      role: json['role'] as String?,
      schoolName: json['schoolName'] as String?,
      expiresAt: json['expiresAt'] as String?,
    );

Map<String, dynamic> _$InviteValidationToJson(_InviteValidation instance) =>
    <String, dynamic>{
      'valid': instance.valid,
      'name': instance.name,
      'email': instance.email,
      'role': instance.role,
      'schoolName': instance.schoolName,
      'expiresAt': instance.expiresAt,
    };
