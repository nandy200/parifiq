import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/models.dart';

// Live tutors feed
final liveTutorsProvider = Provider<List<TutorModel>>((ref) {
  return MockData.tutors.where((t) => t.isLive).toList();
});

// All tutors
final allTutorsProvider = Provider<List<TutorModel>>((ref) {
  return MockData.tutors;
});

// Top rated tutors
final topTutorsProvider = Provider<List<TutorModel>>((ref) {
  final tutors = List<TutorModel>.from(MockData.tutors);
  tutors.sort((a, b) => b.rating.compareTo(a.rating));
  return tutors.take(5).toList();
});

// Upcoming calls for student
final upcomingCallsProvider = Provider<List<CallBooking>>((ref) {
  return MockData.upcomingCalls;
});

// Live lessons
final liveLessonsProvider = Provider<List<LessonModel>>((ref) {
  return MockData.liveLessons;
});

// Recent/recorded lessons
final recentLessonsProvider = Provider<List<LessonModel>>((ref) {
  return MockData.recentLessons;
});

// Single tutor by id
final tutorByIdProvider = Provider.family<TutorModel?, String>((ref, id) {
  try {
    return MockData.tutors.firstWhere((t) => t.id == id);
  } catch (_) {
    return null;
  }
});

// Search query state
final searchQueryProvider = StateProvider<String>((ref) => '');

// Selected filters
final selectedSubjectsProvider = StateProvider<Set<String>>((ref) => {});

// Filtered tutors based on search + filters
final filteredTutorsProvider = Provider<List<TutorModel>>((ref) {
  final query = ref.watch(searchQueryProvider).toLowerCase();
  final subjects = ref.watch(selectedSubjectsProvider);
  var tutors = MockData.tutors;

  if (query.isNotEmpty) {
    tutors = tutors.where((t) {
      return t.name.toLowerCase().contains(query) ||
          t.subject.toLowerCase().contains(query);
    }).toList();
  }

  if (subjects.isNotEmpty) {
    tutors = tutors.where((t) {
      return subjects.any((s) =>
          t.subject.toLowerCase().contains(s.toLowerCase()) ||
          t.tags.any((tag) => tag.toLowerCase().contains(s.toLowerCase())));
    }).toList();
  }

  return tutors;
});

// Messages for a conversation
final messagesProvider =
    StateNotifierProvider.family<MessagesNotifier, List<MessageModel>, String>(
  (ref, tutorId) => MessagesNotifier(tutorId),
);

class MessagesNotifier extends StateNotifier<List<MessageModel>> {
  final String tutorId;

  MessagesNotifier(this.tutorId) : super(MockData.sampleMessages);

  void sendMessage(String content) {
    final msg = MessageModel(
      id: 'm_${DateTime.now().millisecondsSinceEpoch}',
      senderId: 'me',
      senderName: 'Alex',
      content: content,
      timestamp: DateTime.now(),
      isMe: true,
    );
    state = [...state, msg];
  }
}

// Video library tabs
final libraryTabProvider = StateProvider<int>((ref) => 0);

// Countdown timer state (seconds remaining)
final countdownProvider = StateNotifierProvider<CountdownNotifier, Duration>(
  (ref) => CountdownNotifier(),
);

class CountdownNotifier extends StateNotifier<Duration> {
  CountdownNotifier() : super(const Duration(hours: 2, minutes: 14, seconds: 55));

  void tick() {
    if (state.inSeconds > 0) {
      state = state - const Duration(seconds: 1);
    }
  }
}
