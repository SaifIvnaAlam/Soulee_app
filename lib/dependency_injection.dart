import 'package:get_it/get_it.dart';
import 'package:soulee/src/features/feed/application/fetch_post_cubit/fetch_post_cubit.dart';
import 'package:soulee/src/features/feed/domain/interface/i_feed_repository.dart';
import 'package:soulee/src/features/feed/infrastructure/feed_repository.dart';

final getIt = GetIt.instance;

void diSetupLocator() {
  getIt.registerLazySingleton<IFeedRepository>(() => FeedRepository());
  getIt.registerFactory<FetchPostCubit>(() => FetchPostCubit(getIt<IFeedRepository>()));

  //more here
}
