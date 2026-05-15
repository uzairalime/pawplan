//Data Models Hive Id's this needs to be saved inorder to prevent Chaos

// ignore_for_file: constant_identifier_names

import 'package:pawplan/data/models/data_models/otp_auth_response/otp_auth_response.dart';

class AppHiveType {
  static const int UserTypeId = 1;
}

class DataFactory {
  static final Map<Type, Function> _factories = {
    OtpAuthResponse: (data) =>
        OtpAuthResponse.fromJson(Map<String, dynamic>.from(data as Map)),
  };

  static T? parseData<T>(dynamic data) {
    if (data == null) return null;
    // If T is dynamic or Object, return data as is without parsing
    if (T == dynamic || T == Object) {
      return data as T;
    }
    //
    if (_factories.containsKey(T)) {
      if (data is List<dynamic>) {
        return _factories[T]!(data) as T;
      } else {
        return _factories[T]!(data) as T;
      }
    } else {
      throw Exception("Parser not found for type $T");
    }
  }
}
