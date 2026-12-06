import 'package:flutter/material.dart';

import '../../../../core/localization/l10n_extension.dart';
import '../../../../core/widgets/app_button.dart';
import '../../data/models/course_details_model.dart';

/// The main action of the details screen.
/// Not subscribed: "Subscribe now • price". Subscribed: "Continue learning".
class EnrollButton extends StatelessWidget {
  const EnrollButton({
    super.key,
    required this.details,
    required this.isSubscribing,
    required this.onSubscribe,
    required this.onContinue,
  });

  final CourseDetailsModel details;
  final bool isSubscribing;
  final VoidCallback onSubscribe;
  final VoidCallback onContinue;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    if (details.isEnrolled) {
      return AppButton(label: l10n.continueLearning, onPressed: onContinue);
    }

    return AppButton(
      label: l10n.subscribeButton(details.course.price),
      isLoading: isSubscribing,
      onPressed: onSubscribe,
    );
  }
}
