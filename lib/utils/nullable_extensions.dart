extension NullableString on String? {
  bool get isNotNullOrEmpty => this?.isNotEmpty ?? false;
  bool get isNullOrEmpty => !isNotNullOrEmpty;
}

extension NullableIterable on Iterable<dynamic>? {
  bool get isNotNullOrEmpty => this?.isNotEmpty ?? false;
  bool get isNullOrEmpty => !isNotNullOrEmpty;
}
