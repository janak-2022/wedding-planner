import 'dart:async';

import 'package:dartz/dartz.dart';
import 'package:perfect_wedding_planner/index.dart';

typedef ResultFuture<T> = FutureOr<Either<Failure, T>>;

typedef DataMap = Map<String, dynamic>;

typedef OnSearch = void Function(String searchQuery);
