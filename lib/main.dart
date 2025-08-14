import 'package:flutter/material.dart';

/// Entry point of the Seoul Subway Alert app.
void main() {
  runApp(const SeoulSubwayAlertApp());
}

/// Root widget of the application.
class SeoulSubwayAlertApp extends StatelessWidget {
  const SeoulSubwayAlertApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Seoul Subway Alert',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

/// Simple home screen where users can enter their start and end stations.
class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _startController = TextEditingController();
  final TextEditingController _endController = TextEditingController();

  /// Handler for the search button. For now it simply logs the user input.
  void _handleSearch() {
    final start = _startController.text.trim();
    final end = _endController.text.trim();
    // TODO: Integrate route API call here and navigate to a result screen.
    debugPrint('Searching route: start=$start, end=$end');
    if (start.isEmpty || end.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('출발역과 도착역을 모두 입력해주세요.')),
      );
      return;
    }
    // For now show a placeholder dialog
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('경로 검색'),
        content: Text('출발: $start\n도착: $end\n경로 검색 기능은 아직 구현되지 않았습니다.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('확인'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('서울 지하철 하차 알림'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TextField(
              controller: _startController,
              decoration: const InputDecoration(
                labelText: '출발역',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _endController,
              decoration: const InputDecoration(
                labelText: '도착역',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: _handleSearch,
              child: const Text('경로 검색'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _startController.dispose();
    _endController.dispose();
    super.dispose();
  }
}