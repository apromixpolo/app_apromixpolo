/// Rules for pausing apps. See docs/reglas-de-negocio.md.
/// Moves to the routines module when it is migrated.
library;

/// Packages to pause during a focus session.
///
/// Blacklisted apps are blocked unless the routine allows them as an
/// exception. Apps the routine marks as distracting are blocked too.
/// [links] maps a package to its classification in the routine.
Set<String> blockedPackages({
  required Iterable<String> blacklist,
  required Map<String, String> links,
}) =>
    {
      for (final package in blacklist)
        if (links[package] != 'exception') package,
      for (final entry in links.entries)
        if (entry.value == 'distracts') entry.key,
    };
