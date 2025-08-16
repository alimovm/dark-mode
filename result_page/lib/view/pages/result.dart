import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final int score;
  final int total;
  final int correct;
  final int wrong;

  const ResultPage({
    super.key,
    this.score = 100,
    this.total = 20,
    this.correct = 13,
    this.wrong = 7,
  });

  @override
  Widget build(BuildContext context) {
    final completion = total == 0
        ? 0
        : ((correct + wrong) / total * 100).clamp(0, 100).round();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              //  TOP HEADER 
              Padding(
                padding: const EdgeInsets.all(10),
                child: SizedBox(
                  height: 320,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      // Purple rounded header
                      Container(
                        height: 320,
                        decoration: const BoxDecoration(
                          
                          gradient: LinearGradient(
                            colors: [Color(0xff7b1fa2), Color(0xffa450c9)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(20),
                            bottom: Radius.circular(28),
                          ),
                        ),
                      ),
                      // Decorative bubbles
                      const _Bubble(left: 22, top: 28, size: 86, opacity: .18),
                      const _Bubble(left: 120, top: 18, size: 26, opacity: .22),
                      const _Bubble(right: 26, top: 58, size: 64, opacity: .20),
                      const _Bubble(right: 40, top: 6, size: 18, opacity: .24),
                
                      // Back button
                      Positioned(
                        left: 6,
                        top: 6,
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back, color: Colors.white),
                          onPressed: () => Navigator.maybePop(context),
                        ),
                      ),
                
                      // Score ring
                      Positioned.fill(
                        top: 18,
                        child: Align(
                          alignment: Alignment.topCenter,
                          child: _ScoreRing(score: score),
                        ),
                      ),
                
                      // Floating stats card
                      Positioned(
                        left: 20,
                        right: 20,
                        bottom: -52,
                        child: _StatsCard(
                          completion: '$completion%',
                          total: '$total',
                          correct: '$correct',
                          wrong: wrong.toString().padLeft(2, '0'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 72),

              //  BUTTONS GRID 
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: GridView.count(
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  crossAxisCount: 3,
                  mainAxisSpacing: 18,
                  crossAxisSpacing: 18,
                  children: [
                    RoundMenuButton(
                      icon: Icons.refresh_rounded,
                      label: 'Play Again',
                      onTap: () {},
                    ),
                    RoundMenuButton(
                      icon: Icons.remove_red_eye_sharp,
                      label: 'Review Answer',
                      onTap: () {},
                    ),
                    RoundMenuButton(
                      icon: Icons.share_rounded,
                      label: 'Share Score',
                      onTap: () {},
                    ),
                    RoundMenuButton(
                      icon: Icons.picture_as_pdf_rounded,
                      label: 'Generate PDF',
                      onTap: () {},
                    ),
                    RoundMenuButton(
                      icon: Icons.home_rounded,
                      label: 'Home',
                      onTap: () {},
                    ),
                    RoundMenuButton(
                      icon: Icons.settings_rounded,
                      label: 'Leaderboard',
                      onTap: () {},
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

//  Pieces of the ResultPage

class _ScoreRing extends StatelessWidget {
  final int score;
  const _ScoreRing({required this.score});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 45,),
      child: Container(
        width: 176,
        height: 176,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [Color(0xff9c27b0), Color(0xffba68c8)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black26,
              blurRadius: 10,
              offset: Offset(0, 6),
            ),
          ],
        ),
        child: Center(
          child: Container(
            width: 136,
            height: 136,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withOpacity(.18),
            ),
            child: Center(
              child: Container(
                width: 106,
                height: 106,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white.withOpacity(.92),
                ),
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'your Score',
                        style: TextStyle(
                          color: Colors.deepPurple.shade400,
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '$score pt',
                        style: const TextStyle(
                          color: Colors.black87,
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          letterSpacing: .3,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StatsCard extends StatelessWidget {
  final String completion;
  final String total;
  final String correct;
  final String wrong;

  const _StatsCard({
    required this.completion,
    required this.total,
    required this.correct,
    required this.wrong,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 6,
      shadowColor: Colors.black26,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
        ),
        child: GridView(
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisExtent: 44,
            crossAxisSpacing: 12,
            mainAxisSpacing: 8,
          ),
          children: [
            _statTile(
              color: Colors.purple,
              value: completion,
              label: 'Completion',
            ),
            _statTile(
              color: Colors.deepPurple,
              value: total,
              label: 'Total Question',
            ),
            _statTile(color: Colors.green, value: correct, label: 'Correct'),
            _statTile(color: Colors.red, value: wrong, label: 'Wrong'),
          ],
        ),
      ),
    );
  }

  Widget _statTile({
    required Color color,
    required String value,
    required String label,
  }) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          margin: const EdgeInsets.only(right: 10),
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              value,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w800,
                color: Colors.black,
              ),
            ),
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: Colors.black54,fontWeight: FontWeight.w700),
            ),
          ],
        ),
      ],
    );
  }
}

class RoundMenuButton extends StatefulWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const RoundMenuButton({
    super.key,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  State<RoundMenuButton> createState() => _RoundMenuButtonState();
}

class _RoundMenuButtonState extends State<RoundMenuButton> {
  double _scale = 1;

  void _down(_) => setState(() => _scale = .95);
  void _up(_) => setState(() => _scale = 1);
  void _cancel() => setState(() => _scale = 1);

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _scale,
      duration: const Duration(milliseconds: 110),
      child: Material(
        elevation: 4,
        shadowColor: Colors.black12,
        borderRadius: BorderRadius.circular(18),
        color: Colors.white,
        child: InkWell(
          onTap: widget.onTap,
          onTapDown: _down,
          onTapUp: _up,
          onTapCancel: _cancel,
          borderRadius: BorderRadius.circular(18),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 14),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: Colors.purpleAccent,
                  child: Icon(widget.icon, color: Colors.white,size: 22,weight: 20,),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.label,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 12, color: Colors.black,fontWeight: FontWeight.w700),
                  maxLines: 2,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  final double? left, right, top, bottom, size, opacity;
  const _Bubble({
    this.left,
    this.right,
    this.top,
    this.bottom,
    this.size,
    this.opacity,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      right: right,
      top: top,
      bottom: bottom,
      child: Opacity(
        opacity: (opacity ?? .2).toDouble(),
        child: Container(
          width: (size ?? 60).toDouble(),
          height: (size ?? 60).toDouble(),
          decoration: const BoxDecoration(
            color: Colors.white,
            shape: BoxShape.circle,
          ),
        ),
      ),
    );
  }
}
