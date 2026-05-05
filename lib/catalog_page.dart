import 'package:flutter/material.dart';
import 'media_item.dart';
import 'widgets.dart';

// ── Media Card ────────────────────────────────────────────────────────────────

class MediaCard extends StatefulWidget {
  final MediaItem item;
  const MediaCard({super.key, required this.item});

  @override
  State<MediaCard> createState() => _MediaCardState();
}

class _MediaCardState extends State<MediaCard> {
  bool _expanded = false;
  bool _bookmarked = false;

  static const _cream = Color(0xFFF5EDD6);
  static const _gold  = Color(0xFFD4A853);

  @override
  Widget build(BuildContext context) {
    final item = widget.item;

    return GestureDetector(
      onTap: () => setState(() => _expanded = !_expanded),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        curve: Curves.easeInOut,
        margin: const EdgeInsets.only(bottom: 14),
        decoration: BoxDecoration(
          color: const Color(0xFF171310),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _expanded
                ? item.posterColor.withOpacity(0.5)
                : _cream.withOpacity(0.07),
            width: _expanded ? 1.5 : 1,
          ),
          boxShadow: _expanded
              ? [
            BoxShadow(
              color: item.posterColor.withOpacity(0.12),
              blurRadius: 24,
              spreadRadius: 2,
            )
          ]
              : [],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPoster(item),
                  const SizedBox(width: 14),
                  Expanded(child: _buildInfo(item)),
                ],
              ),
            ),
            if (_expanded) _buildTags(item),
          ],
        ),
      ),
    );
  }

  Widget _buildPoster(MediaItem item) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 70,
        height: 100,
        decoration: BoxDecoration(
          color: item.posterColor.withOpacity(0.2),
          border: Border.all(
            color: item.posterColor.withOpacity(_expanded ? 0.55 : 0.25),
            width: 1.5,
          ),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Image.network(
          item.posterUrl,
          width: 70,
          height: 100,
          fit: BoxFit.cover,
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return PosterShimmer(color: item.posterColor);
          },
          errorBuilder: (context, error, stackTrace) {
            return Container(
              color: item.posterColor.withOpacity(0.15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(item.fallbackEmoji,
                      style: const TextStyle(fontSize: 26)),
                  const SizedBox(height: 6),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(2),
                      child: LinearProgressIndicator(
                        value: item.rating / 10,
                        minHeight: 3,
                        backgroundColor: Colors.white.withOpacity(0.1),
                        valueColor: AlwaysStoppedAnimation<Color>(
                            item.posterColor),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildInfo(MediaItem item) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Text(
                item.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: _cream,
                  letterSpacing: 0.1,
                  fontFamily: 'serif',
                  height: 1.2,
                ),
              ),
            ),
            const SizedBox(width: 8),
            GestureDetector(
              onTap: () => setState(() => _bookmarked = !_bookmarked),
              child: Icon(
                _bookmarked
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                size: 18,
                color: _bookmarked ? _gold : _cream.withOpacity(0.3),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          item.director,
          style: TextStyle(
            fontSize: 11,
            color: item.posterColor.withOpacity(0.9),
            fontWeight: FontWeight.w600,
            letterSpacing: 0.3,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: Text(
                item.genre,
                style: TextStyle(fontSize: 11, color: _cream.withOpacity(0.45)),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
              decoration: BoxDecoration(
                color: _cream.withOpacity(0.07),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                '${item.year}  ·  ${item.duration}',
                style: TextStyle(
                  fontSize: 10,
                  color: _cream.withOpacity(0.5),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            RatingStars(rating: item.rating),
            const SizedBox(width: 8),
            Text(
              item.rating.toStringAsFixed(1),
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: _gold,
              ),
            ),
            const Spacer(),
            TypeBadge(type: item.type),
          ],
        ),
        const SizedBox(height: 8),
        Text(
          item.description,
          maxLines: _expanded ? 10 : 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            fontSize: 12,
            color: _cream.withOpacity(0.5),
            height: 1.6,
          ),
        ),
      ],
    );
  }

  Widget _buildTags(MediaItem item) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Divider(color: _cream.withOpacity(0.07), height: 20),
          Row(
            children: [
              Text(
                'TAG',
                style: TextStyle(
                  fontSize: 10,
                  letterSpacing: 2,
                  color: _cream.withOpacity(0.25),
                  fontWeight: FontWeight.w700,
                ),
              ),
              const Spacer(),
              Text(
                'Ketuk untuk tutup ↑',
                style: TextStyle(
                  fontSize: 10,
                  color: item.posterColor.withOpacity(0.6),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: item.tags
                .map((t) => TagPill(tag: t, color: item.posterColor))
                .toList(),
          ),
        ],
      ),
    );
  }
}

// ── Catalog Page ──────────────────────────────────────────────────────────────

class CatalogPage extends StatefulWidget {
  const CatalogPage({super.key});

  @override
  State<CatalogPage> createState() => _CatalogPageState();
}

class _CatalogPageState extends State<CatalogPage> {
  int _typeFilter = 0;
  String _searchQuery = '';
  int _bottomIndex = 0;

  static const _cream = Color(0xFFF5EDD6);
  static const _gold  = Color(0xFFD4A853);

  List<MediaItem> get _filtered {
    return catalog.where((m) {
      final matchType = _typeFilter == 0 ||
          (_typeFilter == 1 && m.type == MediaType.movie) ||
          (_typeFilter == 2 && m.type == MediaType.series);
      final matchSearch =
      m.title.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchType && matchSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0E0C0A),
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),
            _buildSearchBar(),
            const SizedBox(height: 12),
            _buildTypeToggle(),
            const SizedBox(height: 6),
            _buildSubheader(),
            Expanded(child: _buildList()),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 22, 22, 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 4,
                      height: 22,
                      color: _gold,
                      margin: const EdgeInsets.only(right: 10),
                    ),
                    const Text(
                      'CINELOG',
                      style: TextStyle(
                        fontSize: 11,
                        letterSpacing: 5,
                        color: _gold,
                        fontWeight: FontWeight.w800,
                        fontFamily: 'serif',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  'Film &\nSeries',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: _cream,
                    height: 1.0,
                    letterSpacing: -1,
                    fontFamily: 'serif',
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              MiniStatBadge(
                count: catalog.where((m) => m.type == MediaType.movie).length,
                label: 'Films',
                color: _gold,
              ),
              const SizedBox(height: 6),
              MiniStatBadge(
                count: catalog.where((m) => m.type == MediaType.series).length,
                label: 'Series',
                color: const Color(0xFF7CB9E8),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          color: const Color(0xFF1C1916),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: _cream.withOpacity(0.1)),
        ),
        child: Row(
          children: [
            const SizedBox(width: 14),
            Icon(Icons.search, color: _cream.withOpacity(0.3), size: 18),
            const SizedBox(width: 10),
            Expanded(
              child: TextField(
                onChanged: (v) => setState(() => _searchQuery = v),
                style: const TextStyle(
                  fontSize: 14,
                  color: _cream,
                  fontFamily: 'serif',
                ),
                decoration: InputDecoration(
                  hintText: 'Cari judul...',
                  hintStyle: TextStyle(
                    color: _cream.withOpacity(0.28),
                    fontSize: 14,
                  ),
                  border: InputBorder.none,
                  isDense: true,
                ),
              ),
            ),
            if (_searchQuery.isNotEmpty)
              GestureDetector(
                onTap: () => setState(() => _searchQuery = ''),
                child: Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Icon(Icons.close,
                      size: 16, color: _cream.withOpacity(0.4)),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeToggle() {
    final labels = ['Semua', '  Film', '  Series'];
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 22),
      child: Container(
        height: 38,
        decoration: BoxDecoration(
          color: const Color(0xFF1C1916),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: _cream.withOpacity(0.08)),
        ),
        child: Row(
          children: List.generate(3, (i) {
            final active = _typeFilter == i;
            return Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _typeFilter = i),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: active ? _gold : Colors.transparent,
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Center(
                    child: Text(
                      labels[i],
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight:
                        active ? FontWeight.w800 : FontWeight.w500,
                        color: active
                            ? const Color(0xFF0E0C0A)
                            : _cream.withOpacity(0.45),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _buildSubheader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 10, 22, 6),
      child: Row(
        children: [
          Text(
            '${_filtered.length} judul',
            style: TextStyle(
              fontSize: 12,
              color: _cream.withOpacity(0.35),
              letterSpacing: 0.5,
            ),
          ),
          const Spacer(),
          const Icon(Icons.star_rounded, size: 12, color: _gold),
          const SizedBox(width: 4),
          Text(
            'Rating tertinggi dulu',
            style: TextStyle(fontSize: 11, color: _cream.withOpacity(0.35)),
          ),
        ],
      ),
    );
  }

  Widget _buildList() {
    final items = _filtered..sort((a, b) => b.rating.compareTo(a.rating));

    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('🎭', style: TextStyle(fontSize: 44)),
            const SizedBox(height: 12),
            Text(
              'Tidak ditemukan',
              style: TextStyle(
                color: _cream.withOpacity(0.35),
                fontSize: 15,
                fontFamily: 'serif',
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.fromLTRB(22, 4, 22, 24),
      itemCount: items.length,
      itemBuilder: (ctx, i) => MediaCard(item: items[i]),
    );
  }

  Widget _buildBottomNav() {
    final navItems = [
      {'icon': Icons.movie_filter_rounded, 'label': 'Catalog'},
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF130F0C),
        border: Border(top: BorderSide(color: _cream.withOpacity(0.07))),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: List.generate(navItems.length, (i) {
          final active = i == _bottomIndex;
          return GestureDetector(
            onTap: () => setState(() => _bottomIndex = i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 7),
              decoration: BoxDecoration(
                color: active ? _gold.withOpacity(0.12) : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    navItems[i]['icon'] as IconData,
                    color: active ? _gold : _cream.withOpacity(0.28),
                    size: 22,
                  ),
                  const SizedBox(height: 3),
                  Text(
                    navItems[i]['label'] as String,
                    style: TextStyle(
                      fontSize: 10,
                      color: active ? _gold : _cream.withOpacity(0.28),
                      fontWeight:
                      active ? FontWeight.w700 : FontWeight.normal,
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}