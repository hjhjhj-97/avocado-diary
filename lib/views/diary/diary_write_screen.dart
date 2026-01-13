import 'package:flutter/material.dart';
import '../../data/models/diary.dart';
import '../../data/repositories/diary_repository.dart';

class DiaryWriteScreen extends StatefulWidget {
  const DiaryWriteScreen({super.key});

  @override
  State<DiaryWriteScreen> createState() => _DiaryWriteScreenState();
}

class _DiaryWriteScreenState extends State<DiaryWriteScreen> {
  final TextEditingController _contentController = TextEditingController();
  final DiaryRepository _repository = DiaryRepository();

  String _selectedWeather = '☀️';
  TimeOfDay _bedTime = const TimeOfDay(hour: 23, minute: 0);
  TimeOfDay _wakeUpTime = const TimeOfDay(hour: 7, minute: 0);

  final List<String> _tempTodos = [];
  final TextEditingController _todoController = TextEditingController();

  Future<void> _selectTime(BuildContext context, bool isBedTime) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: isBedTime ? _bedTime : _wakeUpTime,
    );
    if (picked != null) {
      setState(() {
        if (isBedTime) _bedTime = picked;
        else _wakeUpTime = picked;
      });
    }
  }

  Future<void> _saveDiary() async {
    if (_contentController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('일기 내용을 입력해 주세요.')),
      );
      return;
    }

    final newDiary = Diary(
      date: DateTime.now().toString().split(' ')[0],
      weather: _selectedWeather,
      bedtime: '${_bedTime.hour}:${_bedTime.minute}',
      wakeup: '${_wakeUpTime.hour}:${_wakeUpTime.minute}',
      content: _contentController.text,
    );

    try {
      await _repository.saveDiaryWithTodos(newDiary, _tempTodos);
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('오늘의 아보카도가 저장되었습니다.')),
      );
      Navigator.pop(context);
    } catch (e) {
      print('저장 중 오류 발생: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFEFAE0),
      appBar: AppBar(
        title: const Text('오늘의 아보카도 기록'),
        backgroundColor: const Color(0xFFCCD5AE),
        actions: [
          IconButton(
          onPressed: _saveDiary,
          icon: const Icon(Icons.check),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSectionTitle('오늘의 날씨'),
            _buildWeatherPicker(),
            const SizedBox(height: 20),

            _buildSectionTitle('수면 기록'),
            _buildSleepPicker(context),
            const SizedBox(height: 20),

            _buildSectionTitle('할 일 목록'),
            _buildTodoSection(),
            const SizedBox(height: 20),

            _buildSectionTitle('오늘의 이야기'),
            _buildJournalField()
          ],
        ),
      ),
    );
  }

  Widget _buildJournalField() {
    return TextField(
      controller: _contentController,
      maxLines: 10,
      decoration: InputDecoration(
        hintText: '오늘 하루는 어땠나요?',
        fillColor: const Color(0xFFFAEDCD),
        filled: true,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildTodoSection() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _todoController,
                decoration: const InputDecoration(
                  hintText: '할 일을 입력하세요',
                  focusedBorder: UnderlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFFD4A373)),
                  ),
                ),
              ),
            ),
            IconButton(
              icon: const Icon(Icons.add, color: Color(0xFFD4A373)),
              onPressed: () {
                if (_todoController.text.isNotEmpty) {
                  setState(() {
                    _tempTodos.add(_todoController.text);
                    _todoController.clear();
                  });
                }
              },
            ),
          ],
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: _tempTodos.length,
          itemBuilder: (context, index) {
            return ListTile(
              leading: const Icon(Icons.check_circle_outline, color: Color(0xFFCCD5AE)),
              title: Text(_tempTodos[index]),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, size: 20),
                onPressed: () => setState(() => _tempTodos.removeAt(index)),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildSleepPicker(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFAEDCD),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          GestureDetector(
            onTap: () => _selectTime(context, true),
            child: _timeTile('취침', _bedTime),
          ),
          const Icon(Icons.arrow_forward, color: Color(0xFFD4A373)),
          GestureDetector(
            onTap: () => _selectTime(context, false),
            child: _timeTile('기상', _wakeUpTime),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xFFD4A373), // 포인트: 브라운
        ),
      ),
    );
  }

  Widget _buildWeatherPicker() {
    List<String> weathers = ['☀️', '☁️', '🌧️', '❄️'];
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: weathers.map((w) {
        return GestureDetector(
          onTap: () => setState(() => _selectedWeather = w),
          child: Container(
            padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: _selectedWeather == w
                    ? const Color(0xFFE9EDC9) // 선택 시 연그린
                    : const Color(0xFFFAEDCD).withValues(alpha: 0.5), // 미선택 시 아주 연한 베이지
                shape: BoxShape.circle, // 사각형 대신 원형으로!
              ),
            child: Text(w, style: const TextStyle(fontSize: 30)),
          ),
        );
      }).toList(),
    );
  }

  Widget _timeTile(String label, TimeOfDay time) {
    return Column(
      children: [
        Text(label, style: const TextStyle(fontSize: 12)),
        Text(
          '${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}