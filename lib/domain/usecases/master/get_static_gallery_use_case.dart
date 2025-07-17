import 'package:perfect_wedding_planner/index.dart';

class GetStaticGalleryUC extends UseCaseWithoutParams<List<GalleryImage>> {
  const GetStaticGalleryUC(this._repository);

  final MasterRepository _repository;

  @override
  ResultFuture<List<GalleryImage>> call() => _repository.getStaticGallery();
}
