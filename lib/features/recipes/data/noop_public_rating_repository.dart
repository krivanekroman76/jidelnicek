import '../domain/public_rating.dart';
import '../domain/public_rating_repository.dart';

/// No-op implementation of [PublicRatingRepository] when cloud features are disabled.
class NoopPublicRatingRepository implements PublicRatingRepository {
  @override
  bool get isAvailable => false;

  @override
  Stream<PublicRatingSummary?> watchSummary(String recipeId) =>
      Stream.value(null);

  @override
  Stream<List<PublicRating>> watchRatings(String recipeId) =>
      Stream.value(const []);

  @override
  Future<PublicRating?> myRating(String recipeId) async => null;

  @override
  Future<void> submit(PublicRating rating) async {}

  @override
  Future<void> delete(String recipeId) async {}
}
