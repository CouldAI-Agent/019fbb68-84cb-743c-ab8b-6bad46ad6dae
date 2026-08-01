import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const LifeWithoutInternetApp());
}

class LifeWithoutInternetApp extends StatelessWidget {
  const LifeWithoutInternetApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Life Without Internet',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.light,
        ),
        useMaterial3: true,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      themeMode: ThemeMode.system,
      initialRoute: '/',
      routes: {
        '/': (context) => const PresentationScreen(),
      },
    );
  }
}

class SlideData {
  final String title;
  final String subtitle;
  final IconData icon;
  final List<String> bulletPoints;
  final Color backgroundColor;

  SlideData({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.bulletPoints,
    required this.backgroundColor,
  });
}

class PresentationScreen extends StatefulWidget {
  const PresentationScreen({super.key});

  @override
  State<PresentationScreen> createState() => _PresentationScreenState();
}

class _PresentationScreenState extends State<PresentationScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  final List<SlideData> _slides = [
    SlideData(
      title: 'Life Without the Internet',
      subtitle: 'A Glimpse Into a Disconnected World',
      icon: Icons.public_off,
      bulletPoints: [
        'Imagine a world where screens are silent.',
        'Information is scarce but deeply valued.',
        'Patience is a daily requirement.',
      ],
      backgroundColor: Colors.teal.shade800,
    ),
    SlideData(
      title: 'Information & Learning',
      subtitle: 'The Era of Physical Research',
      icon: Icons.library_books,
      bulletPoints: [
        'Encyclopedias take up entire bookshelves.',
        'Card catalogs are the search engines of libraries.',
        'Learning requires physical travel and dedicated time.',
        'Fact-checking means consulting experts or books.',
      ],
      backgroundColor: Colors.blueGrey.shade800,
    ),
    SlideData(
      title: 'Communication',
      subtitle: 'Analog Connections',
      icon: Icons.local_post_office,
      bulletPoints: [
        'Landline phones are tethered to the wall.',
        'Handwritten letters carry emotional weight.',
        'Waiting days or weeks for a reply is normal.',
        'No read receipts, no instant anxiety.',
      ],
      backgroundColor: Colors.brown.shade700,
    ),
    SlideData(
      title: 'Navigation & Travel',
      subtitle: 'Finding Your Way Manually',
      icon: Icons.map,
      bulletPoints: [
        'Foldable paper maps dictate the road trip.',
        'Asking locals for directions is a social necessity.',
        'Getting lost is just part of the journey.',
        'No real-time traffic updates or GPS.',
      ],
      backgroundColor: Colors.deepOrange.shade800,
    ),
    SlideData(
      title: 'Entertainment',
      subtitle: 'Physical Media & Scheduled Joy',
      icon: Icons.tv,
      bulletPoints: [
        'Renting VHS tapes from the local video store.',
        'Listening to cassette tapes and CDs.',
        'Watching TV shows only when they air.',
        'Board games and outdoor play dominate free time.',
      ],
      backgroundColor: Colors.purple.shade800,
    ),
    SlideData(
      title: 'The Silver Lining',
      subtitle: 'A Slower, Mindful Pace',
      icon: Icons.nature_people,
      bulletPoints: [
        'Deeper, uninterrupted local connections.',
        'A stark reduction in information fatigue.',
        'Better sleep without glowing screens.',
        'A life lived in the present moment.',
      ],
      backgroundColor: Colors.green.shade800,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentIndex < _slides.length - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _prevPage() {
    if (_currentIndex > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Wrap with KeyboardListener for desktop web presentation controls
    return Scaffold(
      body: CallbackShortcuts(
        bindings: <ShortcutActivator, VoidCallback>{
          const SingleActivator(LogicalKeyboardKey.arrowRight): _nextPage,
          const SingleActivator(LogicalKeyboardKey.space): _nextPage,
          const SingleActivator(LogicalKeyboardKey.arrowLeft): _prevPage,
        },
        child: Focus(
          autofocus: true,
          child: Stack(
            children: [
              PageView.builder(
                controller: _pageController,
                itemCount: _slides.length,
                onPageChanged: (index) {
                  setState(() {
                    _currentIndex = index;
                  });
                },
                itemBuilder: (context, index) {
                  return SlideWidget(slide: _slides[index]);
                },
              ),
              // Navigation Controls Layer
              Positioned(
                bottom: 30,
                left: 0,
                right: 0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 40.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Prev Button
                      AnimatedOpacity(
                        opacity: _currentIndex > 0 ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 200),
                        child: FloatingActionButton(
                          heroTag: 'prev',
                          onPressed: _currentIndex > 0 ? _prevPage : null,
                          backgroundColor: Colors.white24,
                          elevation: 0,
                          child: const Icon(Icons.arrow_back, color: Colors.white),
                        ),
                      ),
                      // Indicators
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        children: List.generate(
                          _slides.length,
                          (index) => AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            height: 12,
                            width: _currentIndex == index ? 32 : 12,
                            decoration: BoxDecoration(
                              color: _currentIndex == index
                                  ? Colors.white
                                  : Colors.white38,
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),
                        ),
                      ),
                      // Next Button
                      AnimatedOpacity(
                        opacity: _currentIndex < _slides.length - 1 ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 200),
                        child: FloatingActionButton(
                          heroTag: 'next',
                          onPressed: _currentIndex < _slides.length - 1 ? _nextPage : null,
                          backgroundColor: Colors.white24,
                          elevation: 0,
                          child: const Icon(Icons.arrow_forward, color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SlideWidget extends StatelessWidget {
  final SlideData slide;

  const SlideWidget({
    super.key,
    required this.slide,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: slide.backgroundColor,
      padding: const EdgeInsets.all(40.0),
      child: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            // Responsive sizing
            final isMobile = constraints.maxWidth < 600;
            final double titleSize = isMobile ? 32 : 56;
            final double subtitleSize = isMobile ? 20 : 32;
            final double iconSize = isMobile ? 80 : 120;
            final double bulletSize = isMobile ? 18 : 26;
            final double bulletSpacing = isMobile ? 12 : 24;

            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  slide.icon,
                  size: iconSize,
                  color: Colors.white.withOpacity(0.9),
                ),
                const SizedBox(height: 30),
                Text(
                  slide.title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: titleSize,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  slide.subtitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: subtitleSize,
                    fontStyle: FontStyle.italic,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 48),
                Expanded(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 800),
                    child: ListView.separated(
                      shrinkWrap: true,
                      physics: const ClampingScrollPhysics(),
                      itemCount: slide.bulletPoints.length,
                      separatorBuilder: (context, index) =>
                          SizedBox(height: bulletSpacing),
                      itemBuilder: (context, index) {
                        return Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '• ',
                              style: TextStyle(
                                fontSize: bulletSize,
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                slide.bulletPoints[index],
                                style: TextStyle(
                                  fontSize: bulletSize,
                                  color: Colors.white.withOpacity(0.95),
                                  height: 1.4,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 60), // Space for bottom controls
              ],
            );
          },
        ),
      ),
    );
  }
}
