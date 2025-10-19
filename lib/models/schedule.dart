class Schedule {
  final int? id;
  final int courseId;
  final String date;
  final String startTime;
  final String endTime;
  final String room;

  Schedule({
    this.id,
    required this.courseId,
    required this.date,
    required this.startTime,
    required this.endTime,
    required this.room,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'courseId': courseId,
    'date': date,
    'startTime': startTime,
    'endTime': endTime,
    'room': room,
  };

  factory Schedule.fromMap(Map<String, dynamic> map) => Schedule(
    id: map['id'],
    courseId: map['courseId'],
    date: map['date'],
    startTime: map['startTime'],
    endTime: map['endTime'],
    room: map['room'],
  );
}
