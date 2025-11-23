import 'package:task_app/core/utils/enums.dart';

class Task {
  final String id;
  final String title;
  final DateTime date;
  final TaskStatus status;

  Task({required this.id, required this.title, required this.date, required this.status});

  Task copyWith({String? id, String? title, DateTime? date, TaskStatus? status}) {
    return Task(id: id ?? this.id, title: title ?? this.title, date: date ?? this.date, status: status ?? this.status);
  }


  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'date': date.millisecondsSinceEpoch,
      'status': status.index,
    };
  }

  factory Task.fromMap(Map<dynamic, dynamic> map) {
    return Task(
      id: map['id'],
      title: map['title'],
      date: DateTime.fromMillisecondsSinceEpoch(map['date']),
      status: TaskStatus.values[map['status']],
    );
  }

  bool get isOverdue {
    if (status == TaskStatus.done) return false;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return date.isBefore(today);
  }

  // Using this to avoid addition of intl package, since this is a test project
  String get formattedDate {
    final months = [
      '',
      'января',
      'февраля',
      'марта',
      'апреля',
      'мая',
      'июня',
      'июля',
      'августа',
      'сентября',
      'октября',
      'ноября',
      'декабря',
    ];
    return "${date.day} ${months[date.month]}";
  }
}
