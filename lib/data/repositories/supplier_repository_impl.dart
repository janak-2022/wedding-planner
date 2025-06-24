import 'package:perfect_wedding_planner/index.dart';

class SupplierRepositoryImpl implements SupplierRepository {
  SupplierRepositoryImpl(this._dataSource);

  final SupplierDataSource _dataSource;
}
