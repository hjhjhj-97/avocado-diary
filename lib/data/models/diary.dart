class Diary {
  final int? id;
  final String date;
  final String weather;
  final String? bedtime;
  final String? wakeup;
  final String? content;
  final String? imagePath;

  Diary({
    this.id,
    required this.date,
    required this.weather,
    this.bedtime,
    this.wakeup,
    this.content,
    this.imagePath,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'date': date,
      'weather': weather,
      'bedtime': bedtime,
      'wakeup': wakeup,
      'content': content,
      'image_path': imagePath,
    };
  }

  factory Diary.fromMap(Map<String, dynamic> map) {
    return Diary(
      id: map['id'],
      date: map['date'],
      weather: map['weather'],
      bedtime: map['bedtime'],
      wakeup: map['wakeup'],
      content: map['content'],
      imagePath: map['image_path'],
    );
  }
}