import 'package:perfect_wedding_planner/index.dart';

abstract interface class SupplierDataSource {
  const SupplierDataSource();
}

class SupplierDataSourceImpl implements SupplierDataSource {
  SupplierDataSourceImpl(this._networkInfo, this._apis, this._service);

  final NetworkInfo _networkInfo;
  final SupplierService _apis;
  final MasterService _service;
}
