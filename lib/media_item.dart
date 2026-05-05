import 'package:flutter/material.dart';

// ── Enum & Model ──────────────────────────────────────────────────────────────

enum MediaType { movie, series }

class MediaItem {
  final String title;
  final String genre;
  final String year;
  final String duration;
  final double rating;
  final String description;
  final String posterUrl;
  final String fallbackEmoji;
  final Color posterColor;
  final MediaType type;
  final List<String> tags;
  final String director;

  const MediaItem({
    required this.title,
    required this.genre,
    required this.year,
    required this.duration,
    required this.rating,
    required this.description,
    required this.posterUrl,
    required this.fallbackEmoji,
    required this.posterColor,
    required this.type,
    required this.tags,
    required this.director,
  });
}

// ── Data ──────────────────────────────────────────────────────────────────────

// Base URL TMDB poster: https://image.tmdb.org/t/p/w200{poster_path}
final List<MediaItem> catalog = [
  MediaItem(
    title: 'Oppenheimer',
    genre: 'Drama · History',
    year: '2023',
    duration: '3j 0m',
    rating: 8.9,
    description:
    'Kisah J. Robert Oppenheimer yang memimpin proyek Manhattan untuk mengembangkan bom atom pertama. Film epik karya Christopher Nolan yang memukau dengan narasi non-linear.',
    posterUrl: 'https://image.tmdb.org/t/p/w200/8Gxv8gSFCU0XGDykEGv7zR1n2ua.jpg',
    fallbackEmoji: '☢️',
    posterColor: const Color(0xFFB5451B),
    type: MediaType.movie,
    tags: ['Epic', 'Must Watch', 'Award Winner'],
    director: 'Christopher Nolan',
  ),
  MediaItem(
    title: 'Dune: Part Two',
    genre: 'Sci-Fi · Adventure',
    year: '2024',
    duration: '2j 46m',
    rating: 8.8,
    description:
    'Paul Atreides bersatu dengan suku Fremen untuk membalaskan dendam atas keluarganya sambil mencegah masa depan yang hanya bisa ia ramalkan.',
    posterUrl: 'https://image.tmdb.org/t/p/w200/1pdfLvkbY9ohJlCjQH2CZjjYVvJ.jpg',
    fallbackEmoji: '🏜️',
    posterColor: const Color(0xFFB8860B),
    type: MediaType.movie,
    tags: ['Spektakuler', 'Sci-Fi Epic', 'Visual Feast'],
    director: 'Denis Villeneuve',
  ),
  MediaItem(
    title: 'Breaking Bad',
    genre: 'Crime · Drama',
    year: '2008',
    duration: '5 Season',
    rating: 9.5,
    description:
    'Guru kimia SMA yang divonis kanker bertransformasi menjadi produsen narkoba paling berbahaya di New Mexico bersama mantan muridnya.',
    posterUrl: 'https://image.tmdb.org/t/p/w200/ggFHVNu6YYI5L9pCfOacjizRGt.jpg',
    fallbackEmoji: '🧪',
    posterColor: const Color(0xFF2E7D32),
    type: MediaType.series,
    tags: ['All-Time Best', 'Thriller', 'Dark'],
    director: 'Vince Gilligan',
  ),
  MediaItem(
    title: 'Interstellar',
    genre: 'Sci-Fi · Drama',
    year: '2014',
    duration: '2j 49m',
    rating: 8.7,
    description:
    'Seorang mantan pilot NASA melakukan perjalanan melalui wormhole di dekat Saturnus untuk menemukan planet baru bagi umat manusia yang sekarat.',
    posterUrl: 'https://image.tmdb.org/t/p/w200/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
    fallbackEmoji: '🌌',
    posterColor: const Color(0xFF1A237E),
    type: MediaType.movie,
    tags: ['Mind-Blowing', 'Emotional', 'Nolan'],
    director: 'Christopher Nolan',
  ),
  MediaItem(
    title: 'Squid Game',
    genre: 'Thriller · Drama',
    year: '2021',
    duration: '2 Season',
    rating: 8.0,
    description:
    'Ratusan orang yang terlilit hutang diundang bermain permainan anak-anak berbahaya dengan hadiah uang senilai 45.6 miliar won Korea.',
    posterUrl: 'https://image.tmdb.org/t/p/w200/dDlEmu3EZ0Pgg93K2SVNLCjCSvE.jpg',
    fallbackEmoji: '🟢',
    posterColor: const Color(0xFF880E4F),
    type: MediaType.series,
    tags: ['Viral', 'Intense', 'Korean'],
    director: 'Hwang Dong-hyuk',
  ),
  MediaItem(
    title: 'The Dark Knight',
    genre: 'Action · Crime',
    year: '2008',
    duration: '2j 32m',
    rating: 9.0,
    description:
    'Batman menghadapi musuh paling ikonik — The Joker — seorang agen kekacauan yang menciptakan teror di Gotham City tanpa motivasi yang jelas.',
    posterUrl: 'https://image.tmdb.org/t/p/w200/qJ2tW6WMUDux911r6m7haRef0WH.jpg',
    fallbackEmoji: '🦇',
    posterColor: const Color(0xFF424242),
    type: MediaType.movie,
    tags: ['Masterpiece', 'Joker', 'Iconic'],
    director: 'Christopher Nolan',
  ),
  MediaItem(
    title: 'Peaky Blinders',
    genre: 'Crime · Drama',
    year: '2013',
    duration: '6 Season',
    rating: 8.8,
    description:
    'Kisah keluarga Shelby — geng kriminal dari Birmingham pasca Perang Dunia I yang tumbuh menjadi kekuatan bawah tanah paling ditakuti di Inggris.',
    posterUrl: 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTQ3hcCaWLDAnR4ANr3vVhW6nsdbQ1SROqu5jHCh48S6zH3jtleLZbzgwpRnO-CCcLXcmrR6RGVd-3Jq23E8_buHB2CMHKQ_aZyMZY9ePc&s=10',
    fallbackEmoji: '🎩',
    posterColor: const Color(0xFF4A148C),
    type: MediaType.series,
    tags: ['Stylish', 'British', 'Gangster'],
    director: 'Steven Knight',
  ),
  MediaItem(
    title: 'Parasite',
    genre: 'Thriller · Drama',
    year: '2019',
    duration: '2j 12m',
    rating: 8.5,
    description:
    'Keluarga miskin yang perlahan menyusup ke kehidupan keluarga kaya, menciptakan ketergantungan yang berujung pada tragedi tak terduga.',
    posterUrl: 'https://image.tmdb.org/t/p/w200/7IiTTgloJzvGI1TAYymCfbfl3vT.jpg',
    fallbackEmoji: '🏠',
    posterColor: const Color(0xFF37474F),
    type: MediaType.movie,
    tags: ['Oscar Winner', 'Twist', 'Korean'],
    director: 'Bong Joon-ho',
  ),
  MediaItem(
    title: 'Severance',
    genre: 'Sci-Fi · Mystery',
    year: '2022',
    duration: '2 Season',
    rating: 8.7,
    description:
    'Karyawan perusahaan Lumon Industries menjalani prosedur "severance" yang memisahkan kenangan kerja dan kehidupan pribadi mereka sepenuhnya.',
    posterUrl: 'https://image.tmdb.org/t/p/w200/nAU74GmpUk7t5iklEp3bufwDq4n.jpg',
    fallbackEmoji: '🏢',
    posterColor: const Color(0xFF006064),
    type: MediaType.series,
    tags: ['Mind-Bending', 'Dystopia', 'Original'],
    director: 'Ben Stiller',
  ),
  MediaItem(
    title: 'Chernobyl',
    genre: 'Drama · History',
    year: '2019',
    duration: '1 Season',
    rating: 9.4,
    description:
    'Rekonstruksi dramatis dari bencana nuklir Chernobyl 1986 — salah satu bencana buatan manusia terbesar dalam sejarah.',
    posterUrl: 'https://image.tmdb.org/t/p/w200/hlLXt2tOPT6RRnjiUmoxyG1LTFi.jpg',
    fallbackEmoji: '⚡',
    posterColor: const Color(0xFF5D4037),
    type: MediaType.series,
    tags: ['True Story', 'Haunting', 'HBO'],
    director: 'Craig Mazin',
  ),
  MediaItem(
    title: 'Everything Everywhere',
    genre: 'Comedy · Action',
    year: '2022',
    duration: '2j 19m',
    rating: 7.8,
    description:
    'Ibu imigran China yang kewalahan menemukan bahwa ia harus menjelajahi semesta paralel untuk menyelamatkan dunia dari ancaman kekacauan.',
    posterUrl: 'https://image.tmdb.org/t/p/w200/w3LxiVYdWWRvEVdn5RYq6jIqkb1.jpg',
    fallbackEmoji: '🥯',
    posterColor: const Color(0xFF6A1B9A),
    type: MediaType.movie,
    tags: ['Multiverse', 'Wholesome', 'Oscar'],
    director: 'Daniel Kwan & Daniel Scheinert',
  ),
];