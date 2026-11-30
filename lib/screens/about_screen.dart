import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  final List<String> developers = const [
    'Athirah Hafiyah (2316770)',
    'Aleya Syafiqah (2316604)',
    'Sheril Damia (2315926)',
    'Athirah Jasnizan (2313190)',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),
        child: Center(
          child: Column(
            children: [
              const Text(
                'Book Exchange',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              // Constrained width + center alignment so the paragraphs sit neatly
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 340),
                child: Column(
                  children: [
                    Text(
                      'Book Exchange helps university students showcase second-hand textbooks they no longer need and browse books offered by peers on campus.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[800], height: 1.5),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'How it works: Browse available textbooks, bookmark your favorites, and reach out directly to the book owner via their listed contact details to arrange a campus meetup.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.grey[700], height: 1.5),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),
              const Divider(),
              const SizedBox(height: 25),

              const Text('Developed by:', style: TextStyle(fontSize: 18)),
              const SizedBox(height: 8),

              Container(
                constraints: const BoxConstraints(maxWidth: 320),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade300),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    ...developers.map(
                      (name) => ListTile(
                        leading: const Icon(
                          Icons.person,
                          color: Color(0xFFCB7087),
                        ),
                        title: Text(name),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              const Text('Version 1.0.0'),
              const SizedBox(height: 24),

              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Close'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
