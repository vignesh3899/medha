import 'dart:ui';
import 'package:flutter/material.dart';
import 'theme.dart';

/// Soft colour glows that give the glass something to blur.
class Backdrop extends StatelessWidget {
  const Backdrop({super.key, required this.child});
  final Widget child;
  Widget glow(Alignment at, Color c) => Positioned.fill(
      child: DecoratedBox(
          decoration: BoxDecoration(
              gradient: RadialGradient(
                  center: at,
                  radius: 1,
                  colors: [c.withAlpha(90), c.withAlpha(0)]))));
  @override
  Widget build(BuildContext context) => Stack(children: [
        glow(Alignment.topRight, blueViolet),
        glow(Alignment.bottomLeft, aconite),
        child,
      ]);
}

class Glass extends StatelessWidget {
  const Glass({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.all(8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(dark ? 24 : 140),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: Colors.white.withAlpha(dark ? 50 : 200)),
            ),
            child: Material(type: MaterialType.transparency, child: child),
          ),
        ),
      ),
    );
  }
}

IconData fileIcon(String name) => name.toLowerCase().endsWith('.pdf')
    ? Icons.picture_as_pdf
    : Icons.description;

class Rise extends StatelessWidget {
  const Rise({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: 1),
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
        builder: (_, v, c) => Opacity(
            opacity: v,
            child: Transform.translate(offset: Offset(0, 16 * (1 - v)), child: c)),
        child: child,
      );
}

class Bubble extends StatelessWidget {
  const Bubble(this.content, {super.key, required this.mine});
  final String content;
  final bool mine;
  @override
  Widget build(BuildContext context) {
    final hasFile = mine && content.contains('\n[FILE]\n');
    var text = hasFile ? content.split('\n[FILE]\n').first : content;
    String? name;
    if (hasFile) {
      final lines = text.split('\n');
      name = lines.first.replaceFirst('📄 ', '');
      text = lines.skip(1).join('\n');
    }
    final color = mine ? Colors.white : null;
    return Rise(
      child: Align(
        alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
        child: Container(
          constraints: BoxConstraints(
              maxWidth: MediaQuery.sizeOf(context).width * .82),
          margin: const EdgeInsets.symmetric(vertical: 4),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: mine
                ? const LinearGradient(colors: [blueViolet, madderViolet])
                : null,
            color: mine ? null : Theme.of(context).colorScheme.surface.withAlpha(200),
            borderRadius: BorderRadius.circular(22).copyWith(
                bottomRight: mine ? const Radius.circular(6) : null,
                bottomLeft: mine ? null : const Radius.circular(6)),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            if (name != null)
              Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(fileIcon(name), color: Colors.white, size: 36),
                const SizedBox(width: 8),
                Flexible(child: Text(name, style: TextStyle(color: color))),
              ]),
            SelectableText(text, style: TextStyle(color: color)),
          ]),
        ),
      ),
    );
  }
}

class TypingDots extends StatefulWidget {
  const TypingDots({super.key});
  @override
  State<TypingDots> createState() => _TypingDotsState();
}

class _TypingDotsState extends State<TypingDots>
    with SingleTickerProviderStateMixin {
  late final c = AnimationController(
      vsync: this, duration: const Duration(seconds: 1))
    ..repeat();
  @override
  void dispose() {
    c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Row(children: [
        for (var i = 0; i < 3; i++)
          Padding(
            padding: const EdgeInsets.all(3),
            child: FadeTransition(
              opacity: TweenSequence([
                TweenSequenceItem(tween: Tween(begin: .2, end: 1.0), weight: 1),
                TweenSequenceItem(tween: Tween(begin: 1.0, end: .2), weight: 1),
              ]).animate(CurvedAnimation(
                  parent: c, curve: Interval(i * .2, .6 + i * .2))),
              child: const CircleAvatar(radius: 5, backgroundColor: aconite),
            ),
          ),
      ]);
}

Widget logo(double size) => ClipRRect(
    borderRadius: BorderRadius.circular(size / 4),
    child: Image.asset('assets/logo.png', width: size));

class Welcome extends StatelessWidget {
  const Welcome({super.key, required this.onPrompt, required this.onCook});
  final void Function(String) onPrompt;
  final VoidCallback onCook;
  @override
  Widget build(BuildContext context) => Center(
        child: SingleChildScrollView(
          child: Rise(
            child: Column(children: [
              logo(120),
              const SizedBox(height: 16),
              Text('How can I help?',
                  style: Theme.of(context).textTheme.headlineSmall),
              Glass(
                child: ListTile(
                    leading: const Icon(Icons.restaurant_menu),
                    title: const Text('Cook with what you have'),
                    onTap: onCook),
              ),
              Wrap(spacing: 8, children: [
                for (final p in const {
                  'Rewrite': 'Rewrite this politely: ',
                  'Summarise': 'Summarise this: ',
                  'Translate': 'Translate to Hindi: ',
                  'Troubleshoot': 'Help me fix this problem: ',
                }.entries)
                  ActionChip(label: Text(p.key), onPressed: () => onPrompt(p.value)),
              ]),
            ]),
          ),
        ),
      );
}

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: const Color(0xFF05020F),
        body: Backdrop(
          child: Center(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: .6, end: 1),
              duration: const Duration(milliseconds: 900),
              curve: Curves.easeOutBack,
              builder: (_, v, c) => Transform.scale(scale: v, child: c),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                logo(160),
                const SizedBox(height: 32),
                const TypingDotsRow(),
              ]),
            ),
          ),
        ),
      );
}

class TypingDotsRow extends StatelessWidget {
  const TypingDotsRow({super.key});
  @override
  Widget build(BuildContext context) =>
      const SizedBox(width: 48, child: TypingDots());
}
