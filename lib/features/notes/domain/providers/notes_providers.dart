import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../shared/domain/providers/dio_network_service_provider.dart';
import '../../data/datasource/notes_remote_datasource.dart';
import '../../data/repositories/notes_repository_impl.dart';
import '../repositories/notes_repository.dart';

final notesRemoteDataSourceProvider = Provider<NotesRemoteDataSource>((ref) {
  final networkService = ref.watch(networkServiceProvider);
  return NotesRemoteDataSourceImpl(networkService);
});

final notesRepositoryProvider = Provider<NotesRepository>((ref) {
  final remoteDataSource = ref.watch(notesRemoteDataSourceProvider);
  return NotesRepositoryImpl(remoteDataSource);
});
