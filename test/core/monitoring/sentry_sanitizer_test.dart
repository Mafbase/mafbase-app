import 'package:flutter_test/flutter_test.dart';
import 'package:seating_generator_web/core/monitoring/sentry_sanitizer.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

void main() {
  group('sanitizeSentryEvent', () {
    test('убирает query и fragment из адреса запроса', () {
      final event = sanitizeSentryEvent(
        SentryEvent(
          request: SentryRequest(
            url: 'https://mafbase.ru/broadcast?tournamentId=42&key=TOKEN#top',
            queryString: 'tournamentId=42&key=TOKEN',
            fragment: 'top',
          ),
        ),
        Hint(),
      );

      expect(event.request!.toJson(), {'url': 'https://mafbase.ru/broadcast'});
    });

    test('убирает fragment без query', () {
      final event = sanitizeSentryEvent(
        SentryEvent(request: SentryRequest(url: 'https://mafbase.ru/club/7#key=TOKEN')),
        Hint(),
      );

      expect(event.request!.url, 'https://mafbase.ru/club/7');
    });

    test('чистит ссылки в тексте исключений и сохраняет остальной текст', () {
      final event = sanitizeSentryEvent(
        SentryEvent(
          exceptions: [
            SentryException(
              type: 'HttpException',
              value: 'Closed, uri = https://mafbase.ru/api/x?key=TOKEN (retry?)',
            ),
          ],
        ),
        Hint(),
      );

      expect(event.exceptions!.single.value, 'Closed, uri = https://mafbase.ru/api/x (retry?)');
    });

    test('не меняет событие без запроса и исключений', () {
      final event = sanitizeSentryEvent(SentryEvent(), Hint());

      expect(event.request, isNull);
      expect(event.exceptions, isNull);
    });
  });

  group('sanitizeSentryBreadcrumb', () {
    test('чистит ссылки в сообщении', () {
      final breadcrumb = sanitizeSentryBreadcrumb(
        Breadcrumb.console(message: 'open wss://mafbase.ru/ws?key=TOKEN failed'),
        Hint(),
      );

      expect(breadcrumb!.message, 'open wss://mafbase.ru/ws failed');
    });

    test('чистит адрес и параметры http-запроса', () {
      final breadcrumb = sanitizeSentryBreadcrumb(
        Breadcrumb.http(
          url: Uri.parse('https://mafbase.ru/api/x?key=TOKEN'),
          method: 'GET',
          statusCode: 200,
          httpQuery: 'key=TOKEN',
          httpFragment: 'top',
        ),
        Hint(),
      );

      expect(breadcrumb!.data, {'url': 'https://mafbase.ru/api/x', 'method': 'GET', 'status_code': 200});
    });

    test('пропускает null', () {
      expect(sanitizeSentryBreadcrumb(null, Hint()), isNull);
    });
  });
}
