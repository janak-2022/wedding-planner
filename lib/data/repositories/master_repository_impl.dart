import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class MasterRepositoryImpl implements MasterRepository {
  final MasterDataSource _dataSource;

  MasterRepositoryImpl(this._dataSource);

  @override
  ResultFuture<CountsData> getCounts(SegmentType params) async {
    try {
      final result = await _dataSource.getCounts(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<Export> export(ExportParams params) async {
    try {
      final result = await _dataSource.export(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<StaticPageData> getStaticPage(StaticPage params) async {
    try {
      final result = await _dataSource.getStaticPage(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<List<GalleryImage>> getStaticGallery() async {
    try {
      final result = await _dataSource.getStaticGallery();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
  
  @override
  ResultFuture<BaseResponse> contactUs(ContactUsParams params) async {
    try {
      final result = await _dataSource.contactUs(params);
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}
