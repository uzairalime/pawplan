import 'package:pawplan/data/models/data_models/base_model/base_model.dart';
import 'package:pawplan/data/models/index.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:hive_ce/hive.dart';

part 'user.freezed.dart';

part 'user.g.dart';

@HiveType(typeId: AppHiveType.UserTypeId)
@freezed
abstract class User extends AppBaseModel with _$User {
  User._();

  factory User({
    @HiveField(0) required String id,
    @HiveField(1) required String email,
    @HiveField(2) required String role,
  }) = _User;

  factory User.fromJson(Map<String, dynamic> json) => _$UserFromJson(json);

  static List<User> listFromJson(List<dynamic> json) =>
      json.map((e) => User.fromJson(e as Map<String, dynamic>)).toList();

  @override
  String get key => id;
}
