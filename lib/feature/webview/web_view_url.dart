/// Адрес для встроенного просмотра: только https с указанным хостом, иначе null.
Uri? parseWebViewUrl(String? url) {
  final uri = Uri.tryParse(url ?? '');
  return uri != null && uri.isScheme('https') && uri.host.isNotEmpty ? uri : null;
}
