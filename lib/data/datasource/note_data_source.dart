import 'package:perfect_wedding_planner/index.dart';

abstract interface class NoteDataSource {
  const NoteDataSource();

  Future<GenericResponse<List<Note>>> getNotes(PaginationParams params);

  Future<GenericResponse<Note>> createNote(Note params);

  Future<GenericResponse<Note>> updateNote(Note params);

  Future<BaseResponse> deleteNote(String params);

  Future<GenericResponse<Note>> getNoteDetails(String params);
}

class NoteDataSourceImpl implements NoteDataSource {
  NoteDataSourceImpl(this._networkInfo, this._apis);

  final NetworkInfo _networkInfo;
  final NoteService _apis;

  @override
  Future<GenericResponse<List<Note>>> getNotes(
    PaginationParams params,
  ) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getNotes(params);
      });

      return GenericResponse.success(
        message: response.message,
        data: response.data?.docs,
      );
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Note>> createNote(Note params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.createNote(params.note);
      });

      final details = await getNoteDetails(response.data?.id ?? '');

      return GenericResponse.success(
        message: response.message,
        data: details.data,
      );
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Note>> updateNote(Note params) async {
    final response = await request(_networkInfo, () {
      return _apis.updateNote(params.id ?? '', params.note);
    });

    final details = await getNoteDetails(response.data?.id ?? '');

    return GenericResponse.success(
      message: response.message,
      data: details.data,
    );
  }

  @override
  Future<BaseResponse> deleteNote(String params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.deleteNote(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }

  @override
  Future<GenericResponse<Note>> getNoteDetails(String params) async {
    try {
      final response = await request(_networkInfo, () {
        return _apis.getNoteDetails(params);
      });

      return response;
    } on ApiException {
      rethrow;
    } on NetworkException {
      rethrow;
    }
  }
}
