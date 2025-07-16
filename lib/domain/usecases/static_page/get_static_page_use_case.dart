import 'package:perfect_wedding_planner/index.dart';

class GetStaticPageUseCase
    extends UseCaseWithParams<StaticPageData, StaticPage> {
  const GetStaticPageUseCase(this._repository);

  final MasterRepository _repository;

  @override
  ResultFuture<StaticPageData> call(StaticPage params) =>
      _repository.getStaticPage(params);
}
