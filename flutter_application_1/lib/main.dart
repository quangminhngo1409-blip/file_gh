import 'package:flutter/material.dart';

void main() => runApp(const TKBApp());

class TKBApp extends StatelessWidget {
  const TKBApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Thời khóa biểu',
      home: const SchedulePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class SchedulePage extends StatelessWidget {
  const SchedulePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> days = [
      'Thứ 2',
      'Thứ 3',
      'Thứ 4',
      'Thứ 5',
      'Thứ 6',
      'Thứ 7',
      'CN',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Thời khóa biểu học kỳ 1 - 2025')),
      body: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Row(
          children: days.map((day) {
            
            return Container(
              width :150,
              child: Column(
                children: [
                  Container(
                    color: Colors.blue.shade100,
                    padding: const EdgeInsets.all(8),
                    child: Text(day,
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16)),
                  ),
                  Expanded(
                    child: Column(
                      children: const [
                        // Ô môn học
                        TKBItem(
                          room: 'H.A9-206',
                          teacher: 'Trần Văn Toàn',
                          time: 'Tiết 1–3',
                          color: Colors.orangeAccent,
                                                    title: 'Toán giải tích',

                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}

class TKBItem extends StatelessWidget {
  final String title, room, teacher, time;
  final Color color;
  final String? name;

  const TKBItem({
    super.key,
    required this.title,
    required this.room,
    required this.teacher,
    required this.time,
    required this.color,
    this.name,
  });


  // const TKBITem(
  //   super.key,
  //   this.title,
  //   this.room,
  //   this.teacher,
  //   this.time,
  //   this.color,
  // );

  @override
  Widget build(BuildContext context) {
    
    return Container(
      margin: const EdgeInsets.all(6),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text('Phòng: $room'),
          Text('GV: $teacher'),
          Text(time),
        ],
      ),
    );
  }
}
