// import 'dart:async';
// import 'dart:convert';
// import 'dart:io' show Platform;

// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:get/get.dart';
// import 'package:pawplan/data/models/data_models/notifications/notification_count/notification_count.dart';
// import 'package:pawplan/data/repositories/base/repository_barrel.dart';
// import 'package:pawplan/utils/log.dart';

// @pragma('vm:entry-point')
// Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp();
//   Log.debug('Handling background message: ${message.messageId}');
// }

// class NotificationService {
//   static final NotificationService _instance = NotificationService._internal();
//   factory NotificationService() => _instance;
//   NotificationService._internal();

//   final FirebaseMessaging _fcm = FirebaseMessaging.instance;
//   final FlutterLocalNotificationsPlugin _localNotifications =
//       FlutterLocalNotificationsPlugin();
//   // final KeyValueStorage _storage = KeyValueStorage();

//   final _onNotificationClick =
//       StreamController<Map<String, dynamic>>.broadcast();
//   Stream<Map<String, dynamic>> get onNotificationClick =>
//       _onNotificationClick.stream;

//   static const String _defaultChannelId = 'high_importance_channel';
//   static const String _defaultChannelName = 'General Notifications';
//   static const String _defaultChannelDesc =
//       'This channel is used for important notifications.';
//   final bool isVerified = false;

//   // Notification count - shared across the app
//   final Rxn<NotificationCount> notificationCount = Rxn<NotificationCount>();

//   /// Check if a notification type is enabled in user preferences
//   // bool isNotificationTypeEnabled(String? type) {
//   //   if (type == null) return true;

//   //   switch (type.toUpperCase()) {
//   //     case 'ORDER':
//   //       return _storage.retrieveBool(StorageKeys.notificationOrder, true);
//   //     case 'OFFER':
//   //       return _storage.retrieveBool(StorageKeys.notificationOffer, true);
//   //     case 'SELLING':
//   //       return _storage.retrieveBool(StorageKeys.notificationSelling, true);
//   //     case 'SOCIAL':
//   //       return _storage.retrieveBool(StorageKeys.notificationSocial, true);
//   //     case 'WALLET':
//   //       return _storage.retrieveBool(StorageKeys.notificationWallet, true);
//   //     case 'SYSTEM':
//   //       return _storage.retrieveBool(StorageKeys.notificationSystem, true);
//   //     default:
//   //       return true;
//   //   }
//   // }

//   Future<void> init() async {
//     try {
//       await _initLocalNotifications();
//       await _requestPermissions();
//       await _setupMessageHandlers();

//       // Reset badge count on iOS when initializing
//       if (Platform.isIOS) {
//         await _resetBadgeCount();
//       }

//       Log.debug('Notification service initialized');
//     } catch (e, stack) {
//       Log.error('Failed to initialize notification service', e, stack);
//       rethrow;
//     }
//   }

//   Future<void> _initLocalNotifications() async {
//     const AndroidInitializationSettings androidSettings =
//         AndroidInitializationSettings('@mipmap/ic_launcher');

//     const DarwinInitializationSettings iosSettings =
//         DarwinInitializationSettings(
//           requestAlertPermission: true,
//           requestBadgePermission: true,
//           requestSoundPermission: true,
//         );

//     const InitializationSettings initSettings = InitializationSettings(
//       android: androidSettings,
//       iOS: iosSettings,
//     );

//     await _localNotifications.initialize(
//       settings: initSettings,
//       onDidReceiveNotificationResponse: (NotificationResponse details) {
//         if (details.payload != null) {
//           _handleNotificationPayload(details.payload!);
//         }
//       },
//     );

//     await _createNotificationChannel(
//       _defaultChannelId,
//       _defaultChannelName,
//       _defaultChannelDesc,
//     );
//   }

//   Future<void> _requestPermissions() async {
//     try {
//       if (Platform.isIOS) {
//         await _fcm.requestPermission(
//           alert: true,
//           announcement: false,
//           badge: true,
//           carPlay: false,
//           criticalAlert: false,
//           provisional: false,
//           sound: true,
//         );
//       } else if (Platform.isAndroid) {
//         await _fcm.requestPermission();
//       }
//     } catch (e, stack) {
//       Log.error('Failed to request notification permissions', e, stack);
//       rethrow;
//     }
//   }

//   Future<void> _setupMessageHandlers() async {
//     FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

//     FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);

//     final RemoteMessage? initialMessage = await _fcm.getInitialMessage();
//     if (initialMessage != null) {
//       _handleOpenedMessage(initialMessage);
//     }

//     FirebaseMessaging.onMessageOpenedApp.listen(_handleOpenedMessage);
//   }

//   Future<void> _createNotificationChannel(
//     String id,
//     String name,
//     String description, {
//     Importance importance = Importance.max,
//     bool enableVibration = true,
//     bool playSound = true,
//   }) async {
//     if (Platform.isAndroid) {
//       final AndroidNotificationChannel channel = AndroidNotificationChannel(
//         id,
//         name,
//         description: description,
//         importance: importance,
//         enableVibration: enableVibration,
//         playSound: playSound,
//         showBadge: true,
//       );

//       await _localNotifications
//           .resolvePlatformSpecificImplementation<
//             AndroidFlutterLocalNotificationsPlugin
//           >()
//           ?.createNotificationChannel(channel);
//     } else if (Platform.isIOS) {
//       await _fcm.setForegroundNotificationPresentationOptions(
//         alert: true,
//         badge: true,
//         sound: true,
//       );
//     }
//   }

//   void _emitNotificationClick(RemoteMessage message) {
//     if (message.data.isNotEmpty) {
//       _onNotificationClick.add({'payload': message.data});
//     }
//   }

//   Future<void> _handleNotificationData(Map<String, dynamic> data) async {
//     final itemType = (data['itemType'] ?? data['type'] ?? data['ITEMTYPE'])
//         ?.toString();
//     final relatedId = (data['relatedId'] ?? data['id'] ?? data['RELATEDID'])
//         ?.toString();

//     if (itemType?.toUpperCase() == 'SERVICE' &&
//         relatedId != null &&
//         relatedId.isNotEmpty) {
//       final response = await repos.serviceRepository.fetchServiceDetails(
//         relatedId,
//       );
//       if (response.success && response.data != null) {
//         // NavigationHelper.navigateTo(
//         //   Routes.serviceDetailsScreen,
//         //   arguments: {'serviceItem': response.data},
//         // );
//       } else {
//         Get.snackbar(
//           'Error',
//           response.message.isNotEmpty ? response.message : 'Service not found',
//         );
//       }
//     }
//   }

//   void _handleNotificationPayload(String payload) {
//     try {
//       final decoded = jsonDecode(payload);
//       if (decoded is Map<String, dynamic>) {
//         _handleNotificationData(decoded);
//         _onNotificationClick.add({'payload': decoded});
//         return;
//       }
//     } catch (_) {
//       final legacy = _parseLegacyMapString(payload);
//       if (legacy != null) {
//         _handleNotificationData(legacy);
//         _onNotificationClick.add({'payload': legacy});
//         return;
//       }
//     }
//     _onNotificationClick.add({'payload': payload});
//   }

//   Map<String, dynamic>? _parseLegacyMapString(String payload) {
//     final trimmed = payload.trim();
//     if (!trimmed.startsWith('{') || !trimmed.endsWith('}')) {
//       return null;
//     }
//     final body = trimmed.substring(1, trimmed.length - 1).trim();
//     if (body.isEmpty) return {};
//     final Map<String, dynamic> result = {};
//     final pairs = body.split(',');
//     for (final pair in pairs) {
//       final idx = pair.indexOf(':');
//       if (idx <= 0) continue;
//       final key = pair.substring(0, idx).trim();
//       final value = pair.substring(idx + 1).trim();
//       if (key.isNotEmpty) {
//         result[key] = value;
//       }
//     }
//     return result.isEmpty ? null : result;
//   }

//   Future<void> _handleOpenedMessage(RemoteMessage message) async {
//     try {
//       Log.debug('Notification opened: ${message.messageId}');
//       _emitNotificationClick(message);
//       await _handleNotificationData(message.data);
//       await fetchNotificationCount();
//     } catch (e, stack) {
//       Log.error('Error handling opened notification', e, stack);
//     }
//   }

//   Future<void> _handleForegroundMessage(RemoteMessage message) async {
//     try {
//       Log.debug('Handling message: ${message.messageId}');
//       Log.debug('Message data: ${message.data}');
//       Log.debug('Message notification: ${message.notification?.title}');

//       // final String? notificationType = message.data['type'] as String?;
//       // if (!isNotificationTypeEnabled(notificationType)) {
//       //   Log.debug(
//       //     'Notification type $notificationType is disabled by user, skipping',
//       //   );
//       //   return;
//       // }
//       final RemoteNotification? notification = message.notification;

//       if (notification != null && true) {
//         await _showLocalNotification(
//           id: message.hashCode,
//           title: notification.title,
//           body: notification.body,
//           payload: jsonEncode(message.data),
//           androidChannelId: _defaultChannelId,
//           androidSmallIcon: notification.android?.smallIcon,
//         );
//       } else if (message.data.isNotEmpty) {
//         final String? title = message.data['title'];
//         final String? body = message.data['body'];

//         if (title != null && body != null) {
//           await _showLocalNotification(
//             id: message.hashCode,
//             title: title,
//             body: body,
//             payload: jsonEncode(message.data),
//             androidChannelId: _defaultChannelId,
//             androidSmallIcon: '@mipmap/ic_launcher',
//           );
//         }
//       }

//       // TODO: Handle different notification types
//       // Example: _handleNotificationType(message.data['type'], message.data);
//       // repos.notificationRepository.fetchNotifications();
//       await fetchNotificationCount();
//     } catch (e, stack) {
//       Log.error('Error handling message', e, stack);
//     }
//   }

//   Future<void> _showLocalNotification({
//     required int id,
//     required String? title,
//     required String? body,
//     String? payload,
//     required String androidChannelId,
//     String? androidSmallIcon,
//   }) async {
//     try {
//       final AndroidNotificationDetails androidDetails =
//           AndroidNotificationDetails(
//             androidChannelId,
//             _defaultChannelName,
//             channelDescription: _defaultChannelDesc,
//             importance: Importance.max,
//             priority: Priority.high,
//             playSound: true,
//             enableVibration: true,
//             showWhen: true,
//             icon: '@mipmap/ic_launcher',
//           );

//       const DarwinNotificationDetails iOSDetails = DarwinNotificationDetails(
//         presentAlert: true,
//         presentBadge: true,
//         presentSound: true,
//       );

//       final NotificationDetails platformDetails = NotificationDetails(
//         android: androidDetails,
//         iOS: iOSDetails,
//       );

//       await _localNotifications.show(
//         id: id,
//         title: title,
//         body: body,
//         notificationDetails: platformDetails,
//         payload: payload,
//       );
//     } catch (e, stack) {
//       Log.error('Failed to show local notification', e, stack);
//     }
//   }

//   Future<String?> getToken() async {
//     try {
//       return _fcm.getToken();
//     } catch (e, stack) {
//       Log.error('Failed to get FCM token', e, stack);
//       return null;
//     }
//   }

//   Future<void> subscribeToTopic(String topic) async {
//     try {
//       await _fcm.subscribeToTopic(topic);
//       Log.debug('Subscribed to topic: $topic');
//     } catch (e, stack) {
//       Log.error('Failed to subscribe to topic: $topic', e, stack);
//       rethrow;
//     }
//   }

//   Future<void> unsubscribeFromTopic(String topic) async {
//     try {
//       await _fcm.unsubscribeFromTopic(topic);
//       Log.debug('Unsubscribed from topic: $topic');
//     } catch (e, stack) {
//       Log.error('Failed to unsubscribe from topic: $topic', e, stack);
//       rethrow;
//     }
//   }

//   Future<void> clearAllNotifications() async {
//     await _localNotifications.cancelAll();
//   }

//   Future<void> fetchNotificationCount() async {
//     try {
//       final response = await repos.notificationRepository
//           .fetchNotificationCount();
//       if (response.success && response.data != null) {
//         notificationCount.value = response.data!;
//       } else {
//         Log.error('Failed to fetch notification count: ${response.message}');
//       }
//     } catch (e, stack) {
//       Log.error('Error fetching notification count', e, stack);
//     }
//   }

//   Future<void> _resetBadgeCount() async {
//     try {
//       await _localNotifications.cancelAll();
//       if (Platform.isIOS) {
//         await _localNotifications
//             .resolvePlatformSpecificImplementation<
//               IOSFlutterLocalNotificationsPlugin
//             >()
//             ?.requestPermissions(alert: true, badge: true, sound: true);
//       }
//       Log.debug('Badge count reset successfully');
//     } catch (e, stack) {
//       Log.error('Failed to reset badge count', e, stack);
//     }
//   }

//   void dispose() {
//     _onNotificationClick.close();
//   }
// }
