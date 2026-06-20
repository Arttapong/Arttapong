import 'dart:async';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: LiveImagePage());
  }
}

class LiveImagePage extends StatefulWidget {
  const LiveImagePage({super.key});

  @override
  State<LiveImagePage> createState() => _LiveImagePageState();
}

class _LiveImagePageState extends State<LiveImagePage> {
  static const String imageUrl = 'http://119.110.213.190/rid/showGIF.php';
  Timer? timer;
  String currentUrl = '';

  @override
  void initState() {
    super.initState();
    _reloadImage();
    timer = Timer.periodic(const Duration(seconds: 5), (_) => _reloadImage());
  }

  void _reloadImage() {
    setState(() {
      currentUrl = '$imageUrl?t=${DateTime.now().millisecondsSinceEpoch}';
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Live Image')),
      body: Center(
        child: Image.network(
          currentUrl,
          key: ValueKey(currentUrl),
          gaplessPlayback: true,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) =>
              const Text('ไม่สามารถโหลดภาพได้'),
        ),
      ),
    );
  }
}
