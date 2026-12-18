import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/public_rating_repository.dart';
import 'noop_public_rating_repository.dart';

final publicRatingRepositoryProvider =
    Provider<PublicRatingRepository>((ref) {
  return NoopPublicRatingRepository();
});
