// lib/main.dart
import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const EnglishReaderApp());

class EnglishReaderApp extends StatelessWidget {
  const EnglishReaderApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'English Reader',
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF0A0F1F),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF7C5CFC),
          secondary: Color(0xFF2DD4BF),
          surface: Color(0xFF111827),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class Story {
  final String title;
  final String titleAr;
  final String level;
  final int minutes;
  final String text;
  final Map<String, String> words;

  const Story({
    required this.title,
    required this.titleAr,
    required this.level,
    required this.minutes,
    required this.text,
    required this.words,
  });
}

const stories = [
  Story(
    title: 'A New Day',
    titleAr: 'يوم جديد',
    level: 'A1',
    minutes: 3,
    text:
        'Sara wakes up early. She opens the window and sees the sun. '
        'Today is Monday. She drinks water and prepares breakfast.',
    words: {
      'wakes up': 'يستيقظ',
      'window': 'نافذة',
      'breakfast': 'فطور',
    },
  ),
  Story(
    title: 'The Mysterious Map',
    titleAr: 'الخريطة الغامضة',
    level: 'B1',
    minutes: 6,
    text:
        'Daniel found an old map in his grandfather’s library. '
        'The map showed a hidden island near the coast.',
    words: {
      'mysterious': 'غامض',
      'grandfather': 'جد',
      'hidden': 'مخفي',
      'coast': 'ساحل',
    },
  ),
];

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedLevel = 0;
  final levels = ['A1', 'A2', 'B1', 'B2'];

  @override
  Widget build(BuildContext context) {
    final shown = stories
        .where((story) => story.level == levels[selectedLevel])
        .toList();

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Reader',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          centerTitle: true,
          backgroundColor: Colors.transparent,
        ),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            SizedBox(
              height: 100,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: levels.length,
                separatorBuilder: (_, __) => const SizedBox(width: 10),
                itemBuilder: (_, index) {
                  final selected = index == selectedLevel;
                  return GestureDetector(
                    onTap: () => setState(() => selectedLevel = index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: 170,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: selected
                            ? const LinearGradient(
                                colors: [Color(0xFF7C5CFC), Color(0xFF9B82FF)],
                              )
                            : null,
                        color: selected
                            ? null
                            : const Color(0xFF111827),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: selected
                              ? Colors.transparent
                              : const Color(0xFF29354A),
                        ),
                      ),
                      child: Text(
                        levels[index],
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            if (shown.isEmpty)
              const _EmptyStories()
            else
              ...shown.map((story) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: StoryCard(
                      story: story,
                      onOpen: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => StoryPage(story: story),
                          ),
                        );
                      },
                    ),
                  )),
          ],
        ),
      ),
    );
  }
}

class StoryCard extends StatelessWidget {
  final Story story;
  final VoidCallback onOpen;

  const StoryCard({super.key, required this.story, required this.onOpen});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onOpen,
      borderRadius: BorderRadius.circular(24),
      child: Container(
        height: 180,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFF111827),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: const Color(0xFF29354A)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Align(
              alignment: Alignment.topLeft,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF7C5CFC),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  '${story.minutes} دقيقة',
                  style: const TextStyle(fontSize: 12),
                ),
              ),
            ),
            const Spacer(),
            Text(
              story.titleAr,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              story.title,
              style: const TextStyle(
                color: Color(0xFF9CA3AF),
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class StoryPage extends StatelessWidget {
  final Story story;

  const StoryPage({super.key, required this.story});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Text(story.titleAr),
          backgroundColor: Colors.transparent,
        ),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF111827),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: Text(
                  story.text,
                  style: const TextStyle(
                    fontSize: 20,
                    height: 1.8,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'الكلمات الصعبة',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            ...story.words.entries.map(
              (word) => Container(
                margin: const EdgeInsets.only(bottom: 8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF111827),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        word.key,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        word.value,
                        textDirection: TextDirection.rtl,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyStories extends StatelessWidget {
  const _EmptyStories();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 160,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Text('لا توجد قصص لهذا المستوى حالياً'),
    );
  }
}