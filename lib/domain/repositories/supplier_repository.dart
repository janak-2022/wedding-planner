import 'package:perfect_wedding_planner/index.dart';

abstract interface class SupplierRepository {
  const SupplierRepository();

  ResultFuture<GenericResponse<List<SupplierGroup>>> getSuppliers(
    PaginationParams params,
  );

  ResultFuture<GenericResponse<Supplier>> createSupplier(SupplierParams params);

  ResultFuture<GenericResponse<Supplier>> updateSupplier(SupplierParams params);

  ResultFuture<BaseResponse> deleteSupplier(String params);

  ResultFuture<GenericResponse<Supplier>> getSupplierDetails(String params);

  ResultFuture<SupplierAnalytics> getAnalytics();

  ResultFuture<BaseResponse> moveSuppliers(MoveDeleteParams params);

  ResultFuture<BaseResponse> deleteSuppliers(MoveDeleteParams params);

  ResultFuture<PaginationData<Supplier>> searchSupplier(PaginationParams params);
}
