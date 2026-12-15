/// An app paused during a focus session.
///
/// Blacklisted apps distract in every routine without being stored; only
/// their exceptions are.
class BlockedApp {
  const BlockedApp(this.packageName, this.name);

  final String packageName;
  final String name;
}
