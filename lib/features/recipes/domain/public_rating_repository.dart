import 'public_rating.dart';

/// Interface for community public rating repository (prepared for future Firestore integration).
abstract interface class PublicRatingRepository {
  bool get isAvailable;

  Stream<PublicRatingSummary?> watchSummary(String recipeId);
  Stream<List<PublicRating>> watchRatings(String recipeId);
  Future<PublicRating?> myRating(String recipeId);
  Future<void> submit(PublicRating rating);
  Future<void> delete(String recipeId);
}
