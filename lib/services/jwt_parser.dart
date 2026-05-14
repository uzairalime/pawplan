import 'dart:convert';
import 'package:pawplan/utils/log.dart';

class JwtParser {
  /// Decodes a JWT token and returns the payload as a Map
  static Map<String, dynamic>? decodeToken(String token) {
    try {
      // JWT format: header.payload.signature
      final parts = token.split('.');
      if (parts.length != 3) {
        Log.error('Invalid JWT format');
        return null;
      }

      // Decode payload (second part)
      final payload = parts[1];
      
      // Add padding if needed
      final paddedPayload = _addPadding(payload);
      
      // Decode from base64
      final decoded = utf8.decode(base64Url.decode(paddedPayload));
      
      // Parse as JSON
      final json = jsonDecode(decoded) as Map<String, dynamic>;
      return json;
    } catch (e) {
      Log.error('Error decoding JWT: $e');
      return null;
    }
  }

  /// Extracts email from JWT token
  static String? getEmail(String token) {
    try {
      final payload = decodeToken(token);
      if (payload == null) return null;
      
      // Common email claim names
      return payload['email'] as String?;
    } catch (e) {
      Log.error('Error extracting email from JWT: $e');
      return null;
    }
  }

  /// Extracts role from JWT token
  static String? getRole(String token) {
    try {
      final payload = decodeToken(token);
      if (payload == null) return null;
      
      // Common role claim names
      return payload['role'] as String? ?? payload['roles'] as String?;
    } catch (e) {
      Log.error('Error extracting role from JWT: $e');
      return null;
    }
  }

  /// Extracts user ID from JWT token
  static String? getUserId(String token) {
    try {
      final payload = decodeToken(token);
      if (payload == null) return null;
      
      // Common ID claim names
      return payload['sub'] as String? ?? 
             payload['userId'] as String? ?? 
             payload['id'] as String?;
    } catch (e) {
      Log.error('Error extracting user ID from JWT: $e');
      return null;
    }
  }

  /// Checks if a JWT token is expired
  /// Returns true if token is expired or cannot be decoded
  static bool isTokenExpired(String token) {
    try {
      final payload = decodeToken(token);
      if (payload == null) return true;

      // Check expiration claim (exp is unix timestamp in seconds)
      final exp = payload['exp'];
      if (exp == null) {
        // No expiration claim, consider it valid
        return false;
      }

      final expirationTime = DateTime.fromMillisecondsSinceEpoch(exp * 1000);
      final currentTime = DateTime.now();

      // Add 1 minute buffer to prevent using token right before expiry
      return currentTime.isAfter(expirationTime.subtract(const Duration(minutes: 1)));
    } catch (e) {
      Log.error('Error checking token expiration: $e');
      return true;
    }
  }

  /// Gets remaining time in seconds until token expires
  /// Returns -1 if token is already expired
  static int getExpirationSeconds(String token) {
    try {
      final payload = decodeToken(token);
      if (payload == null) return -1;

      final exp = payload['exp'];
      if (exp == null) return 0; // No expiration

      final expirationTime = DateTime.fromMillisecondsSinceEpoch(exp * 1000);
      final currentTime = DateTime.now();
      
      final difference = expirationTime.difference(currentTime).inSeconds;
      return difference > 0 ? difference : -1;
    } catch (e) {
      Log.error('Error getting expiration seconds: $e');
      return -1;
    }
  }

  /// Helper method to add padding to base64 string
  static String _addPadding(String base64String) {
    final remainder = base64String.length % 4;
    if (remainder != 0) {
      return base64String + '=' * (4 - remainder);
    }
    return base64String;
  }
}
