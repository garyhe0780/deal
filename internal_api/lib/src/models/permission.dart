class Permission {
  final String resource;
  final String action;

  Permission({
    required this.resource,
    required this.action,
  });

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Permission &&
          runtimeType == other.runtimeType &&
          resource == other.resource &&
          action == other.action;

  @override
  int get hashCode => resource.hashCode ^ action.hashCode;
}
