import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

class DropdownRepositoryImpl implements DropdownRepository {
  final DropDownDataSource dropDownDataSource;

  DropdownRepositoryImpl(this.dropDownDataSource);

  @override
  ResultFuture<List<DropDown>> getAccommodations() async {
    try {
      final result = await dropDownDataSource.getAccommodations();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<List<DropDown>> getEvents() async {
    try {
      final result = await dropDownDataSource.getEvents();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<List<DropDown>> getMenus() async {
    try {
      final result = await dropDownDataSource.getMenus();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<List<DropDown>> getRelationships() async {
    try {
      final result = await dropDownDataSource.getRelationships();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<List<DropDown>> getTables() async {
    try {
      final result = await dropDownDataSource.getTables();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }

  @override
  ResultFuture<List<DropDown>> getTags() async {
    try {
      final result = await dropDownDataSource.getTags();
      return Right(result);
    } on ApiException catch (e) {
      return Left(Failure.fromApiException(e));
    } on NetworkException catch (e) {
      return Left(Failure.fromNetworkException(e));
    }
  }
}
