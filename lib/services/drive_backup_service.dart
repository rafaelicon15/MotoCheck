import 'dart:convert';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis/drive/v3.dart' as drive;
import '../data/database/app_database.dart';
import 'google_auth_client.dart';
import 'google_auth_service.dart';

class DriveBackupService {
  static const _fileName = 'motocheck_backup.json';
  static const lastBackupSettingKey = 'last_backup_time';

  // ── Buscar archivo de respaldo existente en appDataFolder ─────────────────

  static Future<String?> _existingFileId(drive.DriveApi api) async {
    final list = await api.files.list(
      spaces: 'appDataFolder',
      q: "name='$_fileName'",
      $fields: 'files(id)',
    );
    final files = list.files;
    return files == null || files.isEmpty ? null : files.first.id;
  }

  /// Devuelve la fecha de modificación del respaldo en Drive, o null si no existe.
  static Future<DateTime?> getLastBackupTime({
    required GoogleSignInAccount account,
  }) async {
    final client = await GoogleAuthClient.forAccount(account);
    try {
      final api = drive.DriveApi(client);
      final list = await api.files.list(
        spaces: 'appDataFolder',
        q: "name='$_fileName'",
        $fields: 'files(id,modifiedTime)',
      );
      final files = list.files;
      return files == null || files.isEmpty ? null : files.first.modifiedTime;
    } finally {
      client.close();
    }
  }

  // ── Respaldar ─────────────────────────────────────────────────────────────

  static Future<void> backup({
    required AppDatabase db,
    required GoogleSignInAccount account,
  }) async {
    final client = await GoogleAuthClient.forAccount(account);
    try {
      final api = drive.DriveApi(client);
      final jsonMap = await db.exportToJson();
      final bytes = utf8.encode(jsonEncode(jsonMap));
      final media = drive.Media(
        Stream.fromIterable([bytes]),
        bytes.length,
        contentType: 'application/json',
      );
      final fileId = await _existingFileId(api);
      if (fileId != null) {
        await api.files.update(
          drive.File()..name = _fileName,
          fileId,
          uploadMedia: media,
        );
      } else {
        await api.files.create(
          drive.File()
            ..name = _fileName
            ..parents = ['appDataFolder'],
          uploadMedia: media,
        );
      }
      await db.setSetting(
        lastBackupSettingKey,
        DateTime.now().toIso8601String(),
      );
    } finally {
      client.close();
    }
  }

  static Future<void>? _running;
  static bool _pending = false;

  /// Respaldo automático tras un cambio. Se llama sin `await` para no frenar la
  /// interfaz; si ya hay uno en curso, se agenda uno más (con el estado final)
  /// en lugar de subir dos a la vez, que podría duplicar el archivo en Drive.
  static Future<void> backupIfSignedIn(AppDatabase db) {
    if (googleSignInInstance.currentUser == null) return Future.value();
    if (_running != null) {
      _pending = true;
      return _running!;
    }
    return _running = _runBackups(db).whenComplete(() => _running = null);
  }

  static Future<void> _runBackups(AppDatabase db) async {
    do {
      _pending = false;
      final account = googleSignInInstance.currentUser;
      if (account == null) return;
      try {
        await backup(db: db, account: account);
      } catch (error) {
        // El respaldo automático nunca debe bloquear los cambios locales.
        debugPrint(
          'Automatic Google Drive backup failed (${error.runtimeType}).',
        );
      }
    } while (_pending);
  }

  // ── Restaurar ─────────────────────────────────────────────────────────────

  /// Devuelve true si encontró y restauró un respaldo, false si no existe ninguno.
  static Future<bool> restore({
    required AppDatabase db,
    required GoogleSignInAccount account,
  }) async {
    final client = await GoogleAuthClient.forAccount(account);
    try {
      final api = drive.DriveApi(client);
      final fileId = await _existingFileId(api);
      if (fileId == null) return false;

      final media =
          await api.files.get(
                fileId,
                downloadOptions: drive.DownloadOptions.fullMedia,
              )
              as drive.Media;

      final chunks = <int>[];
      await for (final chunk in media.stream) {
        chunks.addAll(chunk);
      }

      final jsonMap = jsonDecode(utf8.decode(chunks)) as Map<String, dynamic>;
      await db.importFromJson(jsonMap);
      return true;
    } finally {
      client.close();
    }
  }
}
