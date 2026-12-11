import 'app_class.dart';

class UsageTotals {
  const UsageTotals({this.helps = 0, this.distracts = 0, this.other = 0});

  final int helps;
  final int distracts;
  final int other;

  int get total => helps + distracts + other;

  UsageTotals add(AppClass appClass, int minutes) => UsageTotals(
        helps: helps + (appClass == AppClass.helps ? minutes : 0),
        distracts: distracts + (appClass == AppClass.distracts ? minutes : 0),
        other: other + (appClass == AppClass.other ? minutes : 0),
      );
}
