import 'dart:async';
import 'dart:math';

import 'package:cashify/core/diagnostics/app_logger.dart';
import 'package:cashify/features/support/domain/support_repository.dart';
import 'package:characters/characters.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class FirebaseSupportRepository implements SupportRepository {
  FirebaseSupportRepository({
    required this.initializeFirebase,
    required this.logger,
  });

  static const _requestsCollection = 'supportRequests';
  static const _limitsCollection = 'supportSendLimits';
  static const _timeout = Duration(seconds: 20);

  final Future<void> Function() initializeFirebase;
  final AppLogger logger;
  Future<void>? _initializing;
  FirebaseFirestore? _database;
  String? _senderId;
  String? _pendingMessage;
  String? _pendingEmail;
  String? _requestId;
  bool _sending = false;

  Future<void> _initialize() async {
    try {
      if (kIsWeb ||
          (defaultTargetPlatform != .android &&
              defaultTargetPlatform != .iOS)) {
        throw const SupportException(.unavailable);
      }
      await initializeFirebase().timeout(_timeout);
      if (Firebase.apps.isEmpty) {
        throw const SupportException(.unavailable);
      }
      final auth = FirebaseAuth.instance;
      final user =
          auth.currentUser ??
          (await auth.signInAnonymously().timeout(_timeout)).user;
      if (user == null) {
        throw const SupportException(.unavailable);
      }
      _senderId = user.uid;
      final database = FirebaseFirestore.instance;
      // Requests should not be stored in an on-disk SDK cache on this device.
      database.settings = const Settings(persistenceEnabled: false);
      _database = database;
    } catch (_) {
      _initializing = null;
      rethrow;
    }
  }

  CollectionReference<Map<String, Object?>> _collection(String name) =>
      _database!
          .collection(name)
          .withConverter<Map<String, Object?>>(
            fromFirestore:
                (
                  DocumentSnapshot<Map<String, Object?>> snapshot,
                  SnapshotOptions? options,
                ) => Map<String, Object?>.unmodifiable(
                  snapshot.data() ?? const <String, Object?>{},
                ),
            toFirestore: (Map<String, Object?> data, SetOptions? options) =>
                data,
          );

  DateTime? _nextAllowedAt(Map<String, Object?>? data) {
    final value = data?['lastSentAt'];
    if (value == null) {
      return null;
    }
    if (value is! Timestamp) {
      throw const SupportException(.unavailable);
    }
    return value.toDate().add(SupportRepository.minimumInterval);
  }

  @override
  Future<DateTime?> nextAllowedSendAt() => _guard(.availability, () async {
    await (_initializing ??= _initialize());
    final snapshot = await _collection(_limitsCollection)
        .doc(_senderId)
        .get(const GetOptions(source: .server))
        .timeout(_timeout);
    return _nextAllowedAt(snapshot.data());
  });

  @override
  Future<void> sendMessage({
    required String email,
    required String message,
  }) async {
    final replyEmail = email.trim();
    final text = message.trim();
    if (!SupportReplyEmail.isValid(replyEmail)) {
      throw const SupportException(.invalidEmail);
    }
    if (text.isEmpty ||
        text.characters.length > SupportRepository.maxMessageLength) {
      throw const SupportException(.invalidMessage);
    }
    if (_sending) {
      throw const SupportException(.rateLimited);
    }
    _sending = true;
    try {
      await _guard(.sending, () async {
        await (_initializing ??= _initialize());
        // Reuse the document id after a lost response to avoid duplicates.
        if (_pendingMessage != text || _pendingEmail != replyEmail) {
          _pendingMessage = text;
          _pendingEmail = replyEmail;
          final random = Random.secure();
          final suffix = List<String>.generate(
            16,
            (_) => random.nextInt(256).toRadixString(16).padLeft(2, '0'),
          ).join();
          _requestId = '${_senderId}_$suffix';
        }
        final request = _collection(_requestsCollection).doc(_requestId);
        final limit = _collection(_limitsCollection).doc(_senderId);
        await _database!.runTransaction<void>((transaction) async {
          final previous = await transaction.get(request);
          final cooldown = await transaction.get(limit);
          if (previous.exists) {
            final saved = previous.data();
            if (saved?['email'] == replyEmail && saved?['message'] == text) {
              return;
            }
            throw const SupportException(.unavailable);
          }
          final next = _nextAllowedAt(cooldown.data());
          if (next != null && next.isAfter(DateTime.now())) {
            throw SupportException(.rateLimited, nextAllowedAt: next);
          }
          transaction.set(request, <String, Object?>{
            'senderId': _senderId,
            'email': replyEmail,
            'message': text,
            'status': 'new',
            'createdAt': FieldValue.serverTimestamp(),
          });
          transaction.set(limit, <String, Object?>{
            'lastSentAt': FieldValue.serverTimestamp(),
            'requestId': _requestId,
          });
        }, timeout: _timeout);
        _pendingMessage = null;
        _pendingEmail = null;
        _requestId = null;
        logger.log(.info, 'Support request saved to Firestore');
      });
    } finally {
      _sending = false;
    }
  }

  Future<T> _guard<T>(
    _SupportOperation operation,
    Future<T> Function() action,
  ) async {
    try {
      return await action();
    } on SupportException {
      rethrow;
    } on TimeoutException {
      logger.log(.warning, 'Support ${operation.name} failed (timeout)');
      throw const SupportException(.network);
    } on FirebaseException catch (error) {
      // Never log user text, contact details or raw SDK error details.
      logger.log(
        .warning,
        'Support ${operation.name} failed (${error.plugin}/${error.code})',
      );
      throw SupportException(switch (error.code) {
        'network-request-failed' ||
        'unavailable' ||
        'deadline-exceeded' => .network,
        'too-many-requests' ||
        'resource-exhausted' ||
        'aborted' => .rateLimited,
        _ => .unavailable,
      });
    } catch (_) {
      logger.log(.warning, 'Support ${operation.name} failed (unexpected)');
      throw const SupportException(.unavailable);
    }
  }
}

enum _SupportOperation { availability, sending }
