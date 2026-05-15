import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/models.dart';

// Tutor's own data
final tutorEarningsProvider = Provider<EarningsData>((ref) {
  return MockData.tutorEarnings;
});

// Tutor's upcoming lessons
final tutorLessonsProvider = Provider<List<LessonModel>>((ref) {
  return [
    LessonModel(
      id: 'tl1',
      title: 'Advanced Calculus: Limits',
      tutorId: 'me',
      tutorName: 'Me',
      subject: 'Mathematics',
      scheduledAt: DateTime.now().add(const Duration(hours: 2)),
      viewerCount: 24,
    ),
    LessonModel(
      id: 'tl2',
      title: 'Organic Chemistry 101',
      tutorId: 'me',
      tutorName: 'Me',
      subject: 'Chemistry',
      scheduledAt: DateTime.now().add(const Duration(days: 1)),
      viewerCount: 18,
    ),
    LessonModel(
      id: 'tl3',
      title: '1-on-1: SAT Prep (Alex R.)',
      tutorId: 'me',
      tutorName: 'Me',
      subject: 'Mathematics',
      scheduledAt: DateTime.now().add(const Duration(days: 1, hours: 4)),
      viewerCount: 1,
    ),
  ];
});

// Is tutor currently live
final isTutorLiveProvider = StateProvider<bool>((ref) => false);

// Viewer count during stream
final streamViewerCountProvider = StateProvider<int>((ref) => 0);

// Go live form state
class GoLiveState {
  final String title;
  final String description;
  final String subject;
  final bool isStarting;

  const GoLiveState({
    this.title = '',
    this.description = '',
    this.subject = '',
    this.isStarting = false,
  });

  GoLiveState copyWith({
    String? title,
    String? description,
    String? subject,
    bool? isStarting,
  }) {
    return GoLiveState(
      title: title ?? this.title,
      description: description ?? this.description,
      subject: subject ?? this.subject,
      isStarting: isStarting ?? this.isStarting,
    );
  }
}

final goLiveStateProvider = StateNotifierProvider<GoLiveNotifier, GoLiveState>(
  (ref) => GoLiveNotifier(),
);

class GoLiveNotifier extends StateNotifier<GoLiveState> {
  GoLiveNotifier() : super(const GoLiveState());

  void setTitle(String v) => state = state.copyWith(title: v);
  void setDescription(String v) => state = state.copyWith(description: v);
  void setSubject(String v) => state = state.copyWith(subject: v);

  Future<void> startStream() async {
    state = state.copyWith(isStarting: true);
    await Future.delayed(const Duration(seconds: 2));
    state = state.copyWith(isStarting: false);
  }
}

// Subscription tiers management
final subscriptionTiersProvider =
    StateNotifierProvider<SubscriptionTiersNotifier, List<SubscriptionTier>>(
  (ref) => SubscriptionTiersNotifier(),
);

class SubscriptionTiersNotifier extends StateNotifier<List<SubscriptionTier>> {
  SubscriptionTiersNotifier()
      : super([
          const SubscriptionTier(
            id: 's1',
            name: 'Basic',
            price: 9.99,
            benefits: ['Access to streams', 'Chat during live', 'Stream replays'],
          ),
          const SubscriptionTier(
            id: 's2',
            name: 'Pro',
            price: 19.99,
            benefits: ['All Basic', 'Downloadable resources', 'Priority Q&A'],
          ),
          const SubscriptionTier(
            id: 's3',
            name: 'Premium',
            price: 39.99,
            benefits: ['All Pro', 'Monthly 1-on-1 session', 'Discord community'],
          ),
        ]);

  void updateTier(SubscriptionTier tier) {
    state = [
      for (final t in state)
        if (t.id == tier.id) tier else t
    ];
  }

  void addTier(SubscriptionTier tier) {
    state = [...state, tier];
  }

  void removeTier(String id) {
    state = state.where((t) => t.id != id).toList();
  }
}

// Live chat messages during stream
final liveChatProvider =
    StateNotifierProvider<LiveChatNotifier, List<MessageModel>>(
  (ref) => LiveChatNotifier(),
);

class LiveChatNotifier extends StateNotifier<List<MessageModel>> {
  LiveChatNotifier()
      : super([
          MessageModel(
            id: 'c1',
            senderId: 'u1',
            senderName: 'Jason_S',
            content: 'Could you explain the constant of integration again?',
            timestamp: DateTime.now().subtract(const Duration(minutes: 5)),
          ),
          MessageModel(
            id: 'c2',
            senderId: 'u2',
            senderName: 'Alice_L',
            content: 'This makes so much more sense than my textbook!',
            timestamp: DateTime.now().subtract(const Duration(minutes: 4)),
          ),
        ]);

  void addMessage(String senderName, String content) {
    final msg = MessageModel(
      id: 'c_${DateTime.now().millisecondsSinceEpoch}',
      senderId: senderName,
      senderName: senderName,
      content: content,
      timestamp: DateTime.now(),
    );
    state = [...state, msg];
  }
}
