import 'package:flutter/material.dart';
import 'media_item.dart';

// ── Rating Stars ──────────────────────────────────────────────────────────────

class RatingStars extends StatelessWidget {
  final double rating;
  const RatingStars({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    final filled = (rating / 2).round().clamp(0, 5);
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        return Icon(
          i < filled ? Icons.star_rounded : Icons.star_outline_rounded,
          size: 13,
          color: i < filled
              ? const Color(0xFFD4A853)
              : Colors.white.withOpacity(0.2),
        );
      }),
    );
  }
}

// ── Type Badge ────────────────────────────────────────────────────────────────

class TypeBadge extends StatelessWidget {
  final MediaType type;
  const TypeBadge({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    final isMovie = type == MediaType.movie;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: isMovie
            ? const Color(0xFFD4A853).withOpacity(0.12)
            : const Color(0xFF7CB9E8).withOpacity(0.12),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: isMovie
              ? const Color(0xFFD4A853).withOpacity(0.3)
              : const Color(0xFF7CB9E8).withOpacity(0.3),
        ),
      ),
      child: Text(
        isMovie ? ' Film' : ' Series',
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w700,
          color: isMovie
              ? const Color(0xFFD4A853)
              : const Color(0xFF7CB9E8),
        ),
      ),
    );
  }
}

// ── Tag Pill ──────────────────────────────────────────────────────────────────

class TagPill extends StatelessWidget {
  final String tag;
  final Color color;
  const TagPill({super.key, required this.tag, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Text(
        tag,
        style: TextStyle(
          fontSize: 11,
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

// ── Mini Stat Badge ───────────────────────────────────────────────────────────

class MiniStatBadge extends StatelessWidget {
  final int count;
  final String label;
  final Color color;
  const MiniStatBadge({
    super.key,
    required this.count,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.25)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            '$count',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w900,
              color: color,
            ),
          ),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              color: color.withOpacity(0.75),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Poster Shimmer ────────────────────────────────────────────────────────────

class PosterShimmer extends StatefulWidget {
  final Color color;
  const PosterShimmer({super.key, required this.color});

  @override
  State<PosterShimmer> createState() => _PosterShimmerState();
}

class _PosterShimmerState extends State<PosterShimmer>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _anim;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..repeat(reverse: true);
    _anim = Tween<double>(begin: 0.08, end: 0.22).animate(
      CurvedAnimation(parent: _ctrl, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _anim,
      builder: (context, _) => Container(
        width: 70,
        height: 100,
        color: widget.color.withOpacity(_anim.value),
        child: Center(
          child: Icon(
            Icons.image_outlined,
            color: widget.color.withOpacity(0.3),
            size: 24,
          ),
        ),
      ),
    );
  }
}