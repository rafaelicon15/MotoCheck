import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis/calendar/v3.dart' as calendar;
import '../data/database/app_database.dart';
import 'google_auth_client.dart';

class GoogleCalendarService {
  /// Apagado por defecto: `calendar.events` es un permiso sensible y Google
  /// limita a 100 usuarios las apps sin verificar. Se activa al compilar con
  /// `"ENABLE_GOOGLE_CALENDAR": "true"` en dart_defines.json una vez aprobada
  /// la verificación OAuth (ver RELEASE.md).
  static const featureEnabled = bool.fromEnvironment('ENABLE_GOOGLE_CALENDAR');

  static const calendarEventsScope =
      'https://www.googleapis.com/auth/calendar.events';
  static const syncEnabledSettingKey = 'google_calendar_sync_enabled';
  static Future<void>? _running;
  static bool _pending = false;

  static Future<void> syncIfEnabled({
    required AppDatabase db,
    required GoogleSignInAccount account,
  }) async {
    if (!featureEnabled) return;
    if (await db.getSetting(syncEnabledSettingKey) != 'true') return;
    await sync(db: db, account: account);
  }

  static Future<void> sync({
    required AppDatabase db,
    required GoogleSignInAccount account,
  }) {
    if (_running != null) {
      _pending = true;
      return _running!;
    }
    return _running = _syncPendingChanges(
      db,
      account,
    ).whenComplete(() => _running = null);
  }

  static Future<void> _syncPendingChanges(
    AppDatabase db,
    GoogleSignInAccount account,
  ) async {
    do {
      _pending = false;
      await _syncOnce(db: db, account: account);
    } while (_pending);
  }

  static Future<void> _syncOnce({
    required AppDatabase db,
    required GoogleSignInAccount account,
  }) async {
    final client = await GoogleAuthClient.forAccount(account);
    try {
      final api = calendar.CalendarApi(client);
      final motos = await db.select(db.motoProfile).get();
      final motoById = {for (final moto in motos) moto.id: moto};
      final records = await db.select(db.maintenanceRecords).get();
      final latestByType = <String, MaintenanceRecord>{};

      for (final record in records) {
        final key = _keyFor(record);
        final current = latestByType[key];
        if (current == null || record.date.isAfter(current.date)) {
          latestByType[key] = record;
        }
      }

      final today = DateTime.now();
      final startOfToday = DateTime(today.year, today.month, today.day);
      final upcoming = <String, calendar.Event>{};
      for (final record in latestByType.values) {
        final due = record.nextServiceDate;
        if (due == null ||
            DateTime(due.year, due.month, due.day).isBefore(startOfToday)) {
          continue;
        }

        final moto = motoById[record.motoId];
        final motoName = moto == null
            ? 'tu moto'
            : '${moto.brand} ${moto.model}';
        final start = DateTime.utc(due.year, due.month, due.day);
        upcoming[_keyFor(record)] = calendar.Event()
          ..summary = 'MotoCheck: ${record.type}'
          ..description = 'Mantenimiento programado para $motoName.'
          ..start = calendar.EventDateTime(date: start)
          ..end = calendar.EventDateTime(
            date: start.add(const Duration(days: 1)),
          )
          ..extendedProperties = calendar.EventExtendedProperties(
            private: {
              'motocheck': 'maintenance',
              'motocheck-key': _keyFor(record),
            },
          );
      }

      final existing = await _listManagedEvents(api);
      for (final entry in upcoming.entries) {
        final matches = existing.remove(entry.key) ?? [];
        if (matches.isEmpty) {
          await api.events.insert(entry.value, 'primary');
          continue;
        }

        final eventId = matches.first.id;
        if (eventId != null) {
          await api.events.patch(entry.value, 'primary', eventId);
        }
        for (final duplicate in matches.skip(1)) {
          final duplicateId = duplicate.id;
          if (duplicateId != null) {
            await api.events.delete('primary', duplicateId);
          }
        }
      }

      for (final staleEvents in existing.values) {
        for (final event in staleEvents) {
          final eventId = event.id;
          if (eventId != null) {
            await api.events.delete('primary', eventId);
          }
        }
      }
    } finally {
      client.close();
    }
  }

  static Future<Map<String, List<calendar.Event>>> _listManagedEvents(
    calendar.CalendarApi api,
  ) async {
    final eventsByKey = <String, List<calendar.Event>>{};
    String? pageToken;
    do {
      final page = await api.events.list(
        'primary',
        privateExtendedProperty: const ['motocheck=maintenance'],
        maxResults: 2500,
        pageToken: pageToken,
        $fields: 'nextPageToken,items(id,extendedProperties(private))',
      );
      for (final event in page.items ?? const <calendar.Event>[]) {
        final key = event.extendedProperties?.private?['motocheck-key'];
        if (key == null || event.id == null) continue;
        eventsByKey.putIfAbsent(key, () => []).add(event);
      }
      pageToken = page.nextPageToken;
    } while (pageToken != null);
    return eventsByKey;
  }

  static String _keyFor(MaintenanceRecord record) =>
      '${record.motoId ?? 'no-moto'}:${record.type}';
}
