class Exam {
  final String subjectName;
  final DateTime dateTime;
  final List<String> rooms;
  final String? assignedRoom;

  const Exam({
    required this.subjectName,
    required this.dateTime,
    required this.rooms,
    this.assignedRoom,
  });
}
