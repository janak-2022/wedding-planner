import 'package:perfect_wedding_planner/index.dart';

abstract interface class MasterRepository {
  const MasterRepository();

  ResultFuture<CountsData> getCounts(SegmentType params);

  ResultFuture<Export> export(ExportParams params);

  ResultFuture<StaticPageData> getStaticPage(StaticPage params);

  ResultFuture<List<GalleryImage>> getStaticGallery();

  ResultFuture<BaseResponse> contactUs(ContactUsParams params);
}
