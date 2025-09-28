import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// ---------------- Providers ----------------

// Provider สำหรับ counter (เก็บค่าตัวเลข)
final counterProvider = StateProvider<int>((ref) => 0);

// Provider สำหรับ theme mode (Light / Dark)
final themeModeProvider = StateProvider<ThemeMode>((ref) => ThemeMode.light);


/// ---------------- Main ----------------

void main() {
  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // อ่านค่า theme จาก provider
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp(
      title: 'Counter + ThemeMode',
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: themeMode, // ใช้ state จาก provider
      home: const HomeScreen(),
    );
  }
}

/// ---------------- Home Screen ----------------

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final count = ref.watch(counterProvider); // อ่านค่า counter
    final themeMode = ref.watch(themeModeProvider); // อ่านค่า theme mode

    return Scaffold(
      appBar: AppBar(
        title: const Text("Riverpod"),
        actions: [
          IconButton(
            icon: Icon(
              themeMode == ThemeMode.light
                  ? Icons.dark_mode
                  : Icons.light_mode,
            ),
            onPressed: () {
              // toggle theme
              ref.read(themeModeProvider.notifier).state =
                  themeMode == ThemeMode.light
                      ? ThemeMode.dark
                      : ThemeMode.light;
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("จำนวนครั้งที่กดปุ่ม"),
            Text(
              '$count',
              style: Theme.of(context).textTheme.displayMedium,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // เพิ่มค่า counter
                ref.read(counterProvider.notifier).state++;
              },
              child: const Text("เพิ่มจำนวน"),
            ),
          ],
        ),
      ),
    );
  }
}
