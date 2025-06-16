import 'package:perfect_wedding_planner/index.dart';

class RecentSearchHelper {
  const RecentSearchHelper(this._preference);

  final PreferenceManager _preference;

  Future<List<String>> addGuestRecentSearch(String item) async {
    return await _preference.addGuestRecentSearch(item);
  }

  Future<List<String>> getGuestRecentSearch() async {
    return await _preference.getGuestRecentSearch();
  }

  Future<List<String>> addChecklistRecentSearch(String item) async {
    return await _preference.addChecklistRecentSearch(item);
  }

  Future<List<String>> getChecklistRecentSearch() async {
    return await _preference.getChecklistRecentSearch();
  }

  Future<List<String>> addBudgetRecentSearch(String item) async {
    return await _preference.addBudgetRecentSearch(item);
  }

  Future<List<String>> getBudgetRecentSearch() async {
    return await _preference.getBudgetRecentSearch();
  }
}
