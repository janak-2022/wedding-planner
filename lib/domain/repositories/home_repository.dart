import 'package:perfect_wedding_planner/index.dart';

abstract interface class HomeRepository {
  const HomeRepository();

  ResultFuture<GenericResponse<HomeData>> getHome();
}