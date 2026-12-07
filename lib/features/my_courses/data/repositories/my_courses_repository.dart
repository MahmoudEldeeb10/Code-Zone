import '../models/subscription_model.dart';

/// The courses the student subscribed to, with his progress.
/// Throws [AppException] when something goes wrong.
abstract class MyCoursesRepository {
  Future<List<SubscriptionModel>> getSubscriptions();
}
