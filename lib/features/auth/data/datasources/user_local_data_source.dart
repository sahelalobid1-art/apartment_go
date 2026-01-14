import '../../../../core/database/api/end_points.dart';
import '../../../../core/database/cache/cache_helper.dart';
import '../../../../core/errors/exceptions.dart';

abstract class UserLocalDataSource {
  Future<void> cacheUserAccessToken(String token);
}

class UserLocalDataSourceImpl implements UserLocalDataSource {
  @override
  Future<void> cacheUserAccessToken(String token) async {
    try {
      final bool isSaved = await CacheHelper.saveData(
        key: ApiKeys.token,
        value: token,
      );
      
      if (!isSaved) {
        throw const CacheException(errorMessage: "Failed to cache user token");
      }
    } catch (e) {
      throw CacheException(errorMessage: e.toString());
    }
  }
}
