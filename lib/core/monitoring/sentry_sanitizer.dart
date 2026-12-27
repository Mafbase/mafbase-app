import 'package:sentry_flutter/sentry_flutter.dart';

final _paramsStart = RegExp('[?#]');
final _urlWithParams = RegExp(r'''\b((?:https?|wss?)://[^\s?#"'<>]+)[?#][^\s"'<>]*''', caseSensitive: false);

/// Убирает из события параметры ссылок: в них бывают ключи трансляций.
T sanitizeSentryEvent<T extends SentryEvent>(T event, Hint hint) {
  final request = event.request;
  if (request != null) {
    request
      ..url = request.url?.split(_paramsStart).first
      ..queryString = null
      ..fragment = null;
  }
  for (final exception in event.exceptions ?? const <SentryException>[]) {
    exception.value = _stripUrlParams(exception.value);
  }
  return event;
}

Breadcrumb? sanitizeSentryBreadcrumb(Breadcrumb? breadcrumb, Hint hint) {
  if (breadcrumb == null) return null;
  final data = breadcrumb.data;
  return breadcrumb
    ..message = _stripUrlParams(breadcrumb.message)
    ..data = data == null
        ? null
        : {
            for (final MapEntry(:key, :value) in data.entries)
              if (key != 'http.query' && key != 'http.fragment') key: value is String ? _stripUrlParams(value) : value,
          };
}

String? _stripUrlParams(String? text) => text?.replaceAllMapped(_urlWithParams, (match) => match[1]!);
