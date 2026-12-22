/// What Android needs to warn about scrolling.
class ScrollGuardPlan {
  const ScrollGuardPlan({
    required this.packages,
    required this.smallMinutes,
    required this.fullMinutes,
    required this.limitMinutes,
    required this.giftUntil,
    this.routineName = '',
    this.routineMinimum = '',
    this.routineReason = '',
    this.streak = 0,
  });

  /// Blacklisted apps.
  final List<String> packages;

  /// Minutes before each notice; 0 means that notice is off.
  final int smallMinutes;
  final int fullMinutes;
  final int limitMinutes;

  /// While the gift hour runs there are no notices. Null when it does not.
  final DateTime? giftUntil;

  /// The routine pending today that the full screen pause mentions.
  final String routineName;
  final String routineMinimum;
  final String routineReason;
  final int streak;

  /// Without apps or with both notices off there is nothing to guard.
  bool get isEmpty =>
      packages.isEmpty || (smallMinutes <= 0 && fullMinutes <= 0);
}
