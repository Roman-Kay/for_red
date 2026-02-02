String stripHtmlTags(String? htmlString) {
  if (htmlString == null || htmlString.isEmpty) return '';

  String text = htmlString;

  text = text.replaceAll(RegExp(r'<[^>]*>'), ' ');

  text = text.replaceAll(RegExp(r'\r\n'), '\n');
  text = text.replaceAll(RegExp(r'\r'), '\n');
  text = text.replaceAll(RegExp(r'\n+'), '\n');

  text = _decodeHtmlEntities(text);

  text = text.trim();
  text = text.replaceAll(RegExp(r'\s+'), ' ');

  return text;
}

String _decodeHtmlEntities(String text) {
  text = text.replaceAll('&quot;', '"');
  text = text.replaceAll('&apos;', "'");
  text = text.replaceAll('&amp;', '&');
  text = text.replaceAll('&lt;', '<');
  text = text.replaceAll('&gt;', '>');
  text = text.replaceAll('&nbsp;', ' ');
  text = text.replaceAll('&#39;', "'");

  return text;
}
