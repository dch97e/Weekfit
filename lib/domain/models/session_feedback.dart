enum FeedbackRating { easy, right, hard }

class SessionFeedback {
  final String sessionId;
  final FeedbackRating rating;
  final DateTime submittedAt;

  const SessionFeedback({
    required this.sessionId,
    required this.rating,
    required this.submittedAt,
  });
}
