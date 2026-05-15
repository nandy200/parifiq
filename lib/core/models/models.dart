class UserModel {
  final String id;
  final String name;
  final String email;
  final String role; // 'student' or 'tutor'
  final String? avatarUrl;
  final List<String> interests;

  const UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.avatarUrl,
    this.interests = const [],
  });

  String get initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? role,
    String? avatarUrl,
    List<String>? interests,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      interests: interests ?? this.interests,
    );
  }
}

class TutorModel {
  final String id;
  final String name;
  final String subject;
  final String bio;
  final double rating;
  final int followers;
  final int hoursLive;
  final String? avatarUrl;
  final bool isLive;
  final int viewerCount;
  final String? thumbnailUrl;
  final List<SubscriptionTier> subscriptionTiers;
  final double hourlyRate;
  final List<String> availableSlots;
  final bool isVerified;
  final List<String> tags;

  const TutorModel({
    required this.id,
    required this.name,
    required this.subject,
    required this.bio,
    required this.rating,
    required this.followers,
    required this.hoursLive,
    this.avatarUrl,
    this.isLive = false,
    this.viewerCount = 0,
    this.thumbnailUrl,
    this.subscriptionTiers = const [],
    this.hourlyRate = 60,
    this.availableSlots = const [],
    this.isVerified = false,
    this.tags = const [],
  });

  String get initials {
    final parts = name.trim().split(' ');
    if (parts.length >= 2) {
      return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
    }
    return name.isNotEmpty ? name[0].toUpperCase() : '?';
  }

  String get followersFormatted {
    if (followers >= 1000) {
      return '${(followers / 1000).toStringAsFixed(1)}k';
    }
    return '$followers';
  }
}

class SubscriptionTier {
  final String id;
  final String name;
  final double price;
  final List<String> benefits;
  final String? color;

  const SubscriptionTier({
    required this.id,
    required this.name,
    required this.price,
    required this.benefits,
    this.color,
  });
}

class LessonModel {
  final String id;
  final String title;
  final String tutorId;
  final String tutorName;
  final String subject;
  final DateTime? scheduledAt;
  final int viewerCount;
  final String? thumbnailUrl;
  final bool isLive;
  final Duration? duration;
  final List<String> tags;
  final double? tutorRating;

  const LessonModel({
    required this.id,
    required this.title,
    required this.tutorId,
    required this.tutorName,
    required this.subject,
    this.scheduledAt,
    this.viewerCount = 0,
    this.thumbnailUrl,
    this.isLive = false,
    this.duration,
    this.tags = const [],
    this.tutorRating,
  });

  String get viewerCountFormatted {
    if (viewerCount >= 1000) {
      return '${(viewerCount / 1000).toStringAsFixed(1)}k';
    }
    return '$viewerCount';
  }

  String get durationFormatted {
    if (duration == null) return '';
    final h = duration!.inHours;
    final m = duration!.inMinutes.remainder(60);
    final s = duration!.inSeconds.remainder(60);
    if (h > 0) {
      return '${h.toString().padLeft(1, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    }
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }
}

class MessageModel {
  final String id;
  final String senderId;
  final String senderName;
  final String content;
  final DateTime timestamp;
  final bool isMe;
  final MessageType type;

  const MessageModel({
    required this.id,
    required this.senderId,
    required this.senderName,
    required this.content,
    required this.timestamp,
    this.isMe = false,
    this.type = MessageType.text,
  });

  String get timeFormatted {
    final h = timestamp.hour;
    final m = timestamp.minute.toString().padLeft(2, '0');
    final period = h >= 12 ? 'PM' : 'AM';
    final hour = h > 12 ? h - 12 : (h == 0 ? 12 : h);
    return '$hour:$m $period';
  }
}

enum MessageType { text, image, file, system }

class CallBooking {
  final String id;
  final String tutorId;
  final String tutorName;
  final String subject;
  final DateTime startTime;
  final DateTime endTime;
  final double price;
  final CallStatus status;

  const CallBooking({
    required this.id,
    required this.tutorId,
    required this.tutorName,
    required this.subject,
    required this.startTime,
    required this.endTime,
    required this.price,
    this.status = CallStatus.upcoming,
  });

  String get dateFormatted {
    const months = [
      '', 'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    return '${months[startTime.month]} ${startTime.day}';
  }

  String get dayOfWeek {
    const days = ['SUN', 'MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT'];
    return days[startTime.weekday % 7];
  }

  String get timeRangeFormatted {
    String fmt(DateTime dt) {
      final h = dt.hour;
      final m = dt.minute.toString().padLeft(2, '0');
      final period = h >= 12 ? 'PM' : 'AM';
      final hour = h > 12 ? h - 12 : (h == 0 ? 12 : h);
      return '$hour:$m $period';
    }
    return '${fmt(startTime)} - ${fmt(endTime)}';
  }
}

enum CallStatus { upcoming, completed, cancelled }

class VideoRecord {
  final String id;
  final String title;
  final String tutorName;
  final String subject;
  final String? thumbnailUrl;
  final Duration duration;
  final int viewCount;
  final DateTime recordedAt;
  final double? progress;

  const VideoRecord({
    required this.id,
    required this.title,
    required this.tutorName,
    required this.subject,
    this.thumbnailUrl,
    required this.duration,
    this.viewCount = 0,
    required this.recordedAt,
    this.progress,
  });

  String get durationFormatted {
    final h = duration.inHours;
    final m = duration.inMinutes.remainder(60);
    final s = duration.inSeconds.remainder(60);
    if (h > 0) {
      return '${h.toString().padLeft(1, '0')}:${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
    }
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }
}

class EarningsData {
  final double totalEarnings;
  final double availableForPayout;
  final double subscriberRevenue;
  final double sessionRevenue;
  final double resourceRevenue;
  final int activeSubscribers;
  final int sessionsThisMonth;
  final List<double> weeklyRevenue;

  const EarningsData({
    required this.totalEarnings,
    required this.availableForPayout,
    required this.subscriberRevenue,
    required this.sessionRevenue,
    required this.resourceRevenue,
    required this.activeSubscribers,
    required this.sessionsThisMonth,
    required this.weeklyRevenue,
  });
}

// ── Mock Data ────────────────────────────────────────────────────────────────

class MockData {
  MockData._();

  static final List<TutorModel> tutors = [
    TutorModel(
      id: 't1',
      name: 'Sarah Jenkins',
      subject: 'Advanced Calculus',
      bio: 'Breaking down complex quantum mechanics into digestible visual metaphors. Former CERN researcher now streaming full-time to help students ace their AP Exams.',
      rating: 4.9,
      followers: 12400,
      hoursLive: 850,
      isLive: true,
      viewerCount: 1200,
      isVerified: true,
      hourlyRate: 60,
      tags: ['Advanced', 'Calculus'],
      availableSlots: ['09:00 AM', '11:30 AM', '02:00 PM', '04:30 PM'],
      subscriptionTiers: [
        const SubscriptionTier(id: 's1', name: 'Basic', price: 9.99, benefits: ['Access to streams', 'Chat during live']),
        const SubscriptionTier(id: 's2', name: 'Pro', price: 19.99, benefits: ['All Basic', 'Resources', 'Priority Q&A']),
        const SubscriptionTier(id: 's3', name: 'Premium', price: 39.99, benefits: ['All Pro', 'Monthly 1-on-1', 'Discord access']),
      ],
    ),
    TutorModel(
      id: 't2',
      name: 'Dr. Aris Thorne',
      subject: 'Quantum Physics',
      bio: 'PhD in Theoretical Physics. Making quantum mechanics accessible to everyone.',
      rating: 4.8,
      followers: 9400,
      hoursLive: 620,
      isLive: true,
      viewerCount: 850,
      isVerified: true,
      hourlyRate: 75,
      tags: ['Physics', 'Intermediate'],
    ),
    TutorModel(
      id: 't3',
      name: 'Alex Rivera',
      subject: 'React & Web Dev',
      bio: 'Senior software engineer teaching modern web development.',
      rating: 4.9,
      followers: 15200,
      hoursLive: 1100,
      isLive: false,
      viewerCount: 0,
      isVerified: true,
      hourlyRate: 80,
      tags: ['Advanced', 'Coding'],
    ),
    TutorModel(
      id: 't4',
      name: 'Elena Zhao',
      subject: 'Organic Chemistry',
      bio: 'Chemistry professor helping pre-med students master organic reactions.',
      rating: 4.8,
      followers: 8200,
      hoursLive: 540,
      isLive: false,
      viewerCount: 0,
      isVerified: false,
      hourlyRate: 65,
      tags: ['Chemistry', 'Intermediate'],
    ),
    TutorModel(
      id: 't5',
      name: 'Marcus Thorne',
      subject: 'Linear Algebra',
      bio: 'Math enthusiast with 10 years of teaching experience.',
      rating: 4.8,
      followers: 7900,
      hoursLive: 480,
      isLive: false,
      viewerCount: 0,
      isVerified: false,
      hourlyRate: 55,
      tags: ['Math', 'Beginner'],
    ),
    TutorModel(
      id: 't6',
      name: 'Prof. James Smith',
      subject: 'Calculus II',
      bio: 'University professor teaching calculus with real-world applications.',
      rating: 4.7,
      followers: 6100,
      hoursLive: 390,
      isLive: false,
      viewerCount: 0,
      isVerified: true,
      hourlyRate: 70,
      tags: ['Calculus', 'Intermediate'],
    ),
    TutorModel(
      id: 't7',
      name: 'Dr. Maria Kosta',
      subject: 'Mathematics',
      bio: 'Passionate about making mathematics beautiful and understandable.',
      rating: 4.9,
      followers: 11000,
      hoursLive: 730,
      isLive: true,
      viewerCount: 1247,
      isVerified: true,
      hourlyRate: 60,
      tags: ['Math', 'Advanced'],
    ),
    TutorModel(
      id: 't8',
      name: 'David Miller',
      subject: 'Physics',
      bio: 'High school and college physics made simple.',
      rating: 4.6,
      followers: 5800,
      hoursLive: 340,
      isLive: true,
      viewerCount: 124,
      isVerified: false,
      hourlyRate: 50,
      tags: ['Physics', 'Beginner'],
    ),
  ];

  static final List<LessonModel> liveLessons = [
    LessonModel(
      id: 'l1',
      title: 'Advanced React Design Patterns',
      tutorId: 't3',
      tutorName: 'Sarah Draemer',
      subject: 'Coding',
      isLive: true,
      viewerCount: 1200,
      tags: ['Advanced', 'Coding'],
    ),
    LessonModel(
      id: 'l2',
      title: 'Organic Chemistry: Carbon Bonds',
      tutorId: 't4',
      tutorName: 'Dr. Aris',
      subject: 'Chemistry',
      isLive: true,
      viewerCount: 850,
      tags: ['Intermediate', 'Chemistry'],
    ),
    LessonModel(
      id: 'l3',
      title: 'Advanced Calculus: Integration by Parts',
      tutorId: 't7',
      tutorName: 'Dr. Maria Kosta',
      subject: 'Mathematics',
      isLive: true,
      viewerCount: 1247,
      tags: ['Math', 'Advanced'],
    ),
  ];

  static final List<LessonModel> recentLessons = [
    LessonModel(
      id: 'v1',
      title: 'Advanced Calculus: Integrals',
      tutorId: 't6',
      tutorName: 'Prof. James Smith',
      subject: 'Math',
      isLive: false,
      viewerCount: 14000,
      duration: const Duration(hours: 1, minutes: 3, seconds: 49),
      scheduledAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    LessonModel(
      id: 'v2',
      title: 'Introduction to Quantum Physics',
      tutorId: 't2',
      tutorName: 'Dr. Aris Thorne',
      subject: 'Physics',
      isLive: false,
      viewerCount: 8500,
      duration: const Duration(minutes: 45, seconds: 12),
      scheduledAt: DateTime.now().subtract(const Duration(days: 4)),
    ),
    LessonModel(
      id: 'v3',
      title: 'UI Design Principles',
      tutorId: 't9',
      tutorName: 'Emma Watson',
      subject: 'Design',
      isLive: false,
      viewerCount: 5200,
      duration: const Duration(minutes: 32, seconds: 45),
      scheduledAt: DateTime.now().subtract(const Duration(days: 6)),
    ),
    LessonModel(
      id: 'v4',
      title: 'World History: The Renaissance',
      tutorId: 't10',
      tutorName: 'Liam Neeson',
      subject: 'History',
      isLive: false,
      viewerCount: 3100,
      duration: const Duration(hours: 1, minutes: 13, seconds: 20),
      scheduledAt: DateTime.now().subtract(const Duration(days: 8)),
    ),
    LessonModel(
      id: 'v5',
      title: 'Organic Chemistry Basics',
      tutorId: 't4',
      tutorName: 'Elena Zhao',
      subject: 'Chemistry',
      isLive: false,
      viewerCount: 4800,
      duration: const Duration(minutes: 38, seconds: 10),
      scheduledAt: DateTime.now().subtract(const Duration(days: 10)),
    ),
  ];

  static final List<CallBooking> upcomingCalls = [
    CallBooking(
      id: 'c1',
      tutorId: 't4',
      tutorName: 'Organic Chemistry Review',
      subject: 'Organic Chemistry Review',
      startTime: DateTime.now().add(const Duration(days: 1, hours: 2)),
      endTime: DateTime.now().add(const Duration(days: 1, hours: 3)),
      price: 60,
      status: CallStatus.upcoming,
    ),
    CallBooking(
      id: 'c2',
      tutorId: 't5',
      tutorName: 'SAT Math Strategy',
      subject: 'SAT Math Strategy',
      startTime: DateTime.now().add(const Duration(days: 3, hours: 1)),
      endTime: DateTime.now().add(const Duration(days: 3, hours: 2)),
      price: 55,
      status: CallStatus.upcoming,
    ),
  ];

  static final List<MessageModel> sampleMessages = [
    MessageModel(
      id: 'm1',
      senderId: 't6',
      senderName: 'Prof. James Smith',
      content: 'Hi Alex! I reviewed your last assignment on integration by parts.',
      timestamp: DateTime.now().subtract(const Duration(hours: 2, minutes: 30)),
      isMe: false,
    ),
    MessageModel(
      id: 'm2',
      senderId: 't6',
      senderName: 'Prof. James Smith',
      content: 'The logic was solid, but you missed a constant in the final step. Want to jump on a quick 5-min stream to clarify?',
      timestamp: DateTime.now().subtract(const Duration(hours: 2, minutes: 29)),
      isMe: false,
    ),
    MessageModel(
      id: 'm3',
      senderId: 'me',
      senderName: 'Alex',
      content: 'That would be great! I was actually struggling with the trigonometric substitution part as well.',
      timestamp: DateTime.now().subtract(const Duration(hours: 2, minutes: 28)),
      isMe: true,
    ),
    MessageModel(
      id: 'm4',
      senderId: 't6',
      senderName: 'Prof. James Smith',
      content: 'Perfect. I\'ll start the lesson stream in a moment. Keep your scratchpad ready!',
      timestamp: DateTime.now().subtract(const Duration(hours: 2, minutes: 27)),
      isMe: false,
    ),
  ];

  static final EarningsData tutorEarnings = EarningsData(
    totalEarnings: 2840,
    availableForPayout: 4280.50,
    subscriberRevenue: 3100,
    sessionRevenue: 1800,
    resourceRevenue: 450,
    activeSubscribers: 142,
    sessionsThisMonth: 12,
    weeklyRevenue: [2.0, 3.0, 4.5, 2.5, 4.0, 3.5, 2.0],
  );
}
