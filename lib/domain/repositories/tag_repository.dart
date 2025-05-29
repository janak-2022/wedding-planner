import 'package:perfect_wedding_planner/index.dart';

abstract interface class TagRepository {
  const TagRepository();

  ResultFuture<List<DropDown>> getTags();

  ResultFuture<GenericResponse<DropDown>> createTag(DropDownParams params);

  ResultFuture<GenericResponse<DropDown>> updateTag(DropDownParams params);
}
