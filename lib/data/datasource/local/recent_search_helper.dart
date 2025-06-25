import 'package:perfect_wedding_planner/index.dart';

class RecentSearchHelper {
  const RecentSearchHelper(this._preference);

  final PreferenceManager _preference;

  Future<List<String>> addGuestRecentSearch(String item) async {
    return await _preference.addRecentSearch(ScreenTag.guests, item);
  }

  Future<List<String>> getGuestRecentSearch() async {
    return await _preference.getRecentSearch(ScreenTag.guests);
  }

  Future<List<String>> addChecklistRecentSearch(String item) async {
    return await _preference.addRecentSearch(ScreenTag.checklist, item);
  }

  Future<List<String>> getChecklistRecentSearch() async {
    return await _preference.getRecentSearch(ScreenTag.checklist);
  }

  Future<List<String>> addBudgetRecentSearch(String item) async {
    return await _preference.addRecentSearch(ScreenTag.budget, item);
  }

  Future<List<String>> getBudgetRecentSearch() async {
    return await _preference.getRecentSearch(ScreenTag.budget);
  }

  Future<List<String>> addSupplierRecentSearch(String item) async {
    return await _preference.addRecentSearch(ScreenTag.supplier, item);
  }

  Future<List<String>> getSupplierRecentSearch() async {
    return await _preference.getRecentSearch(ScreenTag.supplier);
  }
}
