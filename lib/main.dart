// lib/main.dart
import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const PMMPApp());
}

class PMMPApp extends StatelessWidget {
  const PMMPApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PracticeMakesManPerfect',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        textTheme: GoogleFonts.poppinsTextTheme(ThemeData.dark().textTheme),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7C4DFF),
          brightness: Brightness.dark,
        ),
      ),
      home: const LandingPage(),
    );
  }
}

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Full-screen background image + overlay to keep readability
    return Container(
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage("assets/images/image.jpg"),
          fit: BoxFit.cover,
          alignment: Alignment.center,
        ),
      ),

      child: Scaffold(

        // Transparent scaffold so background is visible
        backgroundColor: Colors.black.withOpacity(0.55),
        body: const SafeArea(child: LandingContent()),
      ),
    );
  }
}

class LandingContent extends StatelessWidget {
  const LandingContent({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isWide = width >= 900;
    final isTablet = width >= 600 && width < 900;

    return LayoutBuilder(builder: (context, constraints) {
      return Stack(
        children: [
          // Decorative floating shapes (subtle, non-generic feel)
          const FloatingDecorations(),
          SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isWide ? 80 : (isTablet ? 36 : 20),
              vertical: 28,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const TopBar(),
                SizedBox(height: isWide ? 36 : 20),
                if (isWide)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: const [
                      Expanded(flex: 6, child: HeroTexts()),
                      SizedBox(width: 28),
                      Expanded(flex: 4, child: HeroPanel()),
                    ],
                  )
                else ...const [
                  HeroTexts(),
                  SizedBox(height: 18),
                  HeroPanel(),
                ],
                const SizedBox(height: 28),
                const FeatureSection(),
                const SizedBox(height: 24),
                const QuoteRow(),
                const SizedBox(height: 20),
                const Footer(),
              ],
            ),
          ),
        ],
      );
    });
  }
}

/// ---------------- Top Bar ----------------
class TopBar extends StatelessWidget {
  const TopBar({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        // Custom logo circle with gradient (unique)
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [
              scheme.primary.withOpacity(0.95),
              scheme.primaryContainer.withOpacity(0.9)
            ]),
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: scheme.primary.withOpacity(0.28),
                blurRadius: 18,
                offset: const Offset(0, 6),
              )
            ],
          ),
          child: const Icon(Icons.insights_rounded, color: Colors.white),
        ),
        const SizedBox(width: 12),
        Text(
          "PracticeMakesManPerfect",
          style: TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 18,
            color: Colors.white.withOpacity(0.95),
          ),
        ),
        const Spacer(),
        // Top actions adapt for small screens
        if (MediaQuery.of(context).size.width > 560) ...[
          TextButton(onPressed: () {}, child: const Text("Courses")),
          TextButton(onPressed: () {}, child: const Text("Pricing")),
          const SizedBox(width: 8),
        ],
        FilledButton(
          onPressed: () {


          },
          child: const Text("Sign In"),
        )
      ],
    );
  }
}

/// ------------- Hero Left Texts --------------
class HeroTexts extends StatelessWidget {
  const HeroTexts({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final width = MediaQuery.of(context).size.width;
    final bigFont = width >= 900 ? 48.0 : (width >= 600 ? 40.0 : 32.0);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Main title with gradient stroke
        Text(
          "Crack JEE with\nSmart Practice",
          style: TextStyle(
            fontSize: bigFont,
            height: 1.05,
            fontWeight: FontWeight.w900,
            foreground: Paint()
              ..shader = LinearGradient(
                colors: [Colors.white, scheme.primary.withOpacity(0.95)],
              ).createShader(const Rect.fromLTWH(0, 0, 300, 70)),
          ),
        ),
        const SizedBox(height: 12),
        // Animated tagline (typewriter)
        const TypewriterTagline(
          lines: [
            "Personalized mock tests",
            "Instant analytics",
            "Daily discipline, massive results"
          ],
        ),
        const SizedBox(height: 18),
        // CTAs
        Wrap(
          spacing: 12,
          runSpacing: 8,
          children: [
            ElevatedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.play_arrow_rounded),
              label: const Padding(
                padding: EdgeInsets.symmetric(vertical: 14, horizontal: 6),
                child: Text("Start Practicing", style: TextStyle(fontSize: 16)),
              ),
              style: ElevatedButton.styleFrom(
                elevation: 12,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                backgroundColor: scheme.primary,
              ),
            ),
            OutlinedButton(
              onPressed: () {},
              child: const Padding(
                padding: EdgeInsets.symmetric(vertical: 14, horizontal: 6),
                child: Text("Explore Courses", style: TextStyle(fontSize: 16)),
              ),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: scheme.primary.withOpacity(0.6)),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
            )
          ],
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            Icon(Icons.verified, color: scheme.primary, size: 18),
            const SizedBox(width: 8),
            Text("Trusted by 50k+ aspirants",
                style: TextStyle(color: Colors.white.withOpacity(0.86))),
          ],
        ),
      ],
    );
  }
}

/// ------------- Hero Right Panel --------------
class HeroPanel extends StatelessWidget {
  const HeroPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.black.withOpacity(0.45),
            Colors.black.withOpacity(0.28),
          ],
        ),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.rocket_launch, color: scheme.primary),
              const SizedBox(width: 8),
              const Text("Kickstart Your Prep",
                  style: TextStyle(fontWeight: FontWeight.w800, fontSize: 16)),
            ],
          ),
          const SizedBox(height: 12),
          const MiniStatRow(),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: () {},
            child: const Padding(
              padding: EdgeInsets.symmetric(vertical: 12, horizontal: 6),
              child: Text("Take a Free Mock Test"),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: scheme.primary,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
          )
        ],
      ),
    );
  }
}

class MiniStatRow extends StatelessWidget {
  const MiniStatRow({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        _smallStat(Icons.quiz_outlined, "Daily Qs", "50+", scheme),
        _smallStat(Icons.category_outlined, "Topic Cov.", "100%", scheme),
        _smallStat(Icons.trending_up_rounded, "Avg Gain", "+23%", scheme),
      ],
    );
  }

  Widget _smallStat(IconData icon, String label, String value, ColorScheme s) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: s.primary, size: 18),
          const SizedBox(width: 10),
          Expanded(child: Text(label, style: TextStyle(color: Colors.white.withOpacity(0.9)))),
          Text(value, style: TextStyle(fontWeight: FontWeight.w800, color: s.primary)),
        ],
      ),
    );
  }
}

/// -------------- Typewriter Tagline --------------
class TypewriterTagline extends StatefulWidget {
  final List<String> lines;
  final Duration charDelay;
  final Duration pauseBetween;

  const TypewriterTagline({
    super.key,
    required this.lines,
    this.charDelay = const Duration(milliseconds: 45),
    this.pauseBetween = const Duration(milliseconds: 900),
  });

  @override
  State<TypewriterTagline> createState() => _TypewriterTaglineState();
}

class _TypewriterTaglineState extends State<TypewriterTagline> {
  int lineIndex = 0;
  String visible = "";
  Timer? _timer;
  int charIndex = 0;
  bool deleting = false;

  @override
  void initState() {
    super.initState();
    _startTyping();
  }

  void _startTyping() {
    _timer?.cancel();
    _timer = Timer.periodic(widget.charDelay, (t) {
      final current = widget.lines[lineIndex];
      setState(() {
        if (!deleting) {
          if (charIndex < current.length) {
            charIndex++;
            visible = current.substring(0, charIndex);
          } else {
            // pause then start deleting
            deleting = true;
            _timer?.cancel();
            Future.delayed(widget.pauseBetween, () {
              _startTyping();
            });
          }
        } else {
          if (charIndex > 0) {
            charIndex--;
            visible = current.substring(0, charIndex);
          } else {
            // move to next line
            deleting = false;
            lineIndex = (lineIndex + 1) % widget.lines.length;
          }
        }
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          visible,
          style: TextStyle(fontSize: 16, color: Colors.white.withOpacity(0.9)),
        ),
        const SizedBox(width: 6),
        // blinking caret
        const BlinkingCaret()
      ],
    );
  }
}

class BlinkingCaret extends StatefulWidget {
  const BlinkingCaret({super.key});

  @override
  State<BlinkingCaret> createState() => _BlinkingCaretState();
}

class _BlinkingCaretState extends State<BlinkingCaret> {
  bool show = true;
  Timer? t;
  @override
  void initState() {
    super.initState();
    t = Timer.periodic(const Duration(milliseconds: 500), (_) {
      setState(() => show = !show);
    });
  }

  @override
  void dispose() {
    t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 180),
      opacity: show ? 1 : 0,
      child: Container(width: 6, height: 18, color: Colors.white.withOpacity(0.9)),
    );
  }
}

/// --------------- Feature Section --------------
class FeatureSection extends StatelessWidget {
  const FeatureSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final cross = width > 1100 ? 4 : (width > 800 ? 3 : (width > 520 ? 2 : 1));

    return GridView.count(
      crossAxisCount: cross,
      crossAxisSpacing: 14,
      mainAxisSpacing: 14,
      childAspectRatio: 1.25,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: const [
        FeatureCard(icon: Icons.quiz_outlined, title: "Mock Tests", desc: "Real exam pattern mocks with timer & review."),
        FeatureCard(icon: Icons.analytics_outlined, title: "Analytics", desc: "Instant reports: accuracy, speed & weak topics."),
        FeatureCard(icon: Icons.calendar_today_outlined, title: "Daily Practice", desc: "Micro-sessions made for consistent progress."),
        FeatureCard(icon: Icons.support_agent_outlined, title: "Mentorship", desc: "Expert doubt solving & strategy calls."),
      ],
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  const FeatureCard({super.key, required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: Colors.black.withOpacity(0.45),
        border: Border.all(color: Colors.white.withOpacity(0.06)),
      ),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Icon(icon, size: 28, color: scheme.primary),
        const SizedBox(height: 12),
        Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
        const SizedBox(height: 8),
        Text(desc, style: TextStyle(color: Colors.white.withOpacity(0.9), fontSize: 13)),
        const Spacer(),
        Align(alignment: Alignment.bottomRight, child: Icon(Icons.arrow_forward_rounded, size: 18, color: Colors.white.withOpacity(0.7))),
      ]),
    );
  }
}

/// --------------- Quote Row --------------
class QuoteRow extends StatelessWidget {
  const QuoteRow({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: scheme.primary.withOpacity(0.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(children: [
        const Icon(Icons.format_quote_rounded),
        const SizedBox(width: 10),
        Expanded(child: Text("Practice Today, Perfect Tomorrow — small steps every day lead to big results.", style: TextStyle(color: Colors.white.withOpacity(0.95)))),
        FilledButton(
          onPressed: () {},
          child: const Text("Get Started"),
        )
      ]),
    );
  }
}

/// --------------- Footer --------------
class Footer extends StatelessWidget {
  const Footer({super.key});

  @override
  Widget build(BuildContext context) {
    final year = DateTime.now().year;
    return Column(
      children: [
        const SizedBox(height: 8),
        Divider(color: Colors.white.withOpacity(0.08)),
        const SizedBox(height: 8),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          runSpacing: 8,
          children: [
            Text("© $year PracticeMakesManPerfect", style: TextStyle(color: Colors.white.withOpacity(0.9))),
            Text("Contact: hello@pmmp.app  •  +91-99999-99999", style: TextStyle(color: Colors.white.withOpacity(0.75))),
          ],
        ),
      ],
    );
  }
}

/// --------------- Floating Decorations (non-generic feel) --------------
class FloatingDecorations extends StatefulWidget {
  const FloatingDecorations({super.key});

  @override
  State<FloatingDecorations> createState() => _FloatingDecorationsState();
}

class _FloatingDecorationsState extends State<FloatingDecorations> with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  final Random rnd = Random();

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(seconds: 16))..repeat();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return IgnorePointer(
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          // draw 3 soft floating blobs, positions move with sin/cos
          return Stack(children: [
            Positioned(
              left: size.width * 0.06 + sin(_c.value * 2 * pi) * 20,
              top: size.height * 0.12 + cos(_c.value * 2 * pi) * 12,
              child: _SoftBlob(radius: 120, color: Colors.purpleAccent.withOpacity(0.09)),
            ),
            Positioned(
              right: size.width * 0.06 + cos(_c.value * 2 * pi) * 24,
              top: size.height * 0.28 + sin(_c.value * 2 * pi) * 16,
              child: _SoftBlob(radius: 90, color: Colors.blueAccent.withOpacity(0.06)),
            ),
            Positioned(
              left: size.width * 0.2 + sin(_c.value * 2 * pi * 1.2) * 28,
              bottom: size.height * 0.08 + cos(_c.value * 2 * pi * 1.2) * 10,
              child: _SoftBlob(radius: 80, color: Colors.tealAccent.withOpacity(0.05)),
            ),
          ]);
        },
      ),
    );
  }
}

class _SoftBlob extends StatelessWidget {
  final double radius;
  final Color color;
  const _SoftBlob({required this.radius, required this.color, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: radius,
      height: radius,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(radius * 0.6),
        boxShadow: [BoxShadow(color: color, blurRadius: 36, spreadRadius: 6)],
      ),
    );
  }
}
