import 'package:get_it/get_it.dart';
import 'package:movie_app/movies/data/datasource/movie_remote_datasource.dart';
import 'package:movie_app/movies/data/repository/movie_repository.dart';
import 'package:movie_app/movies/domain/repository/base_movie_repository.dart';
import 'package:movie_app/movies/domain/usecases/get_now_playing_movies_usecase.dart';
import 'package:movie_app/movies/presentation/controllers/movie_bloc.dart';

final sl = GetIt.instance;

class ServiceLocator {
  void init() {
    ///Bloc
    sl.registerFactory<MovieBloc>(() => MovieBloc(sl()));

    ///Usecases
    sl.registerLazySingleton<GetNowPlayingMoviesUsecase>(
      () => GetNowPlayingMoviesUsecase(baseMovieRepository: sl()),
    );

    ///Repositories
    sl.registerLazySingleton<BaseMovieRepository>(
      () => MovieRepository(datasource: sl()),
    );

    ///RemoteDatasources
    sl.registerLazySingleton<BaseMovieRemoteDatasource>(
      () => MovieRemoteDatasource(),
    );
  }
}
