import 'package:vendor_app/core/core.dart';

class VendorNotificationsRepository {
  VendorNotificationsRepository(this._client);

  final ApiClient _client;

  Future<PaginatedResult<AppNotificationModel>> listNotifications({int page = 1}) async {
    final env = await _client.get(
      ApiPaths.notifications,
      queryParameters: {'page': page, 'limit': 25},
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => AppNotificationModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return PaginatedResult(
      items: env.data,
      meta: env.meta != null
          ? PaginationMeta.fromJson(env.meta!)
          : PaginationMeta(total: env.data.length, page: page, limit: 25, totalPages: 1),
    );
  }

  Future<void> markRead(String id) async =>
      _client.patch(ApiPaths.notificationRead(id), parser: (raw) => raw);

  Future<void> markAllRead() async =>
      _client.patch(ApiPaths.notificationsReadAll, parser: (raw) => raw);

  Future<UserRatingsSummaryModel> getUserRatings(String userId) async {
    final env = await _client.get(
      ApiPaths.reviewsForUser(userId),
      parser: (raw) => UserRatingsSummaryModel.fromJson(Map<String, dynamic>.from(raw! as Map)),
    );
    return env.data;
  }

  Future<List<ServiceCategoryModel>> getCategories() async {
    final env = await _client.get(
      ApiPaths.serviceCategories,
      parser: (raw) => (raw as List<dynamic>)
          .map((e) => ServiceCategoryModel.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
    return env.data;
  }
}
