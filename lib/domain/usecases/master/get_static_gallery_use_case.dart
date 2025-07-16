import 'package:perfect_wedding_planner/index.dart';

class GetStaticGalleryUC extends UseCaseWithoutParams<List<String>> {
  const GetStaticGalleryUC(this._repository);

  final MasterRepository _repository;

  @override
  ResultFuture<List<String>> call() => _repository.getStaticGallery();
}
