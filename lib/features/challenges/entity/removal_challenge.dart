/// The challenge to take an app out of the blacklist.
class RemovalChallenge {
  const RemovalChallenge({
    required this.assignmentId,
    required this.appId,
    required this.appName,
    required this.title,
    required this.instruction,
    this.reflection,
  });

  final int assignmentId;
  final int appId;
  final String appName;
  final String title;
  final String instruction;

  /// What the user wrote so far.
  final String? reflection;
}
