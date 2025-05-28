import 'package:perfect_wedding_planner/index.dart';

abstract interface class EventRepository {
  const EventRepository();

  ResultFuture<List<DropDown>> getEvents();
}
