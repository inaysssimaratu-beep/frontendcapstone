import 'package:flutter/material.dart';
import '../../models/vocabulary.dart';

// Data dummy vocabulary
const List<Vocabulary> dummyVocabularies = [
  // Daily Life
  Vocabulary(
    id: 1,
    categoryId: 1,
    word: 'Routine',
    translation: 'Rutinitas',
    pronunciation: '/ruːˈtiːn/',
    example: 'I have a morning routine.',
  ),
  Vocabulary(
    id: 2,
    categoryId: 1,
    word: 'Deadline',
    translation: 'Batas waktu',
    pronunciation: '/ˈded.laɪn/',
    example: 'The deadline is tomorrow.',
  ),
  Vocabulary(
    id: 3,
    categoryId: 1,
    word: 'Habit',
    translation: 'Kebiasaan',
    pronunciation: '/ˈhæb.ɪt/',
    example: 'Reading is a good habit.',
  ),

  // Education
  Vocabulary(
    id: 4,
    categoryId: 2,
    word: 'Assignment',
    translation: 'Tugas',
    pronunciation: '/əˈsaɪn.mənt/',
    example: 'I finished my assignment.',
  ),
  Vocabulary(
    id: 5,
    categoryId: 2,
    word: 'Knowledge',
    translation: 'Pengetahuan',
    pronunciation: '/ˈnɑː.lɪdʒ/',
    example: 'Knowledge is important.',
  ),

  // Food & Drink
  Vocabulary(
    id: 6,
    categoryId: 3,
    word: 'Ingredient',
    translation: 'Bahan makanan',
    pronunciation: '/ɪnˈɡriː.di.ənt/',
    example: 'What are the ingredients?',
  ),
  Vocabulary(
    id: 7,
    categoryId: 3,
    word: 'Delicious',
    translation: 'Lezat',
    pronunciation: '/dɪˈlɪʃ.əs/',
    example: 'This food is delicious.',
  ),

  // Travel
  Vocabulary(
    id: 8,
    categoryId: 4,
    word: 'Destination',
    translation: 'Tujuan',
    pronunciation: '/ˌdes.tɪˈneɪ.ʃən/',
    example: 'Bali is my next destination.',
  ),
  Vocabulary(
    id: 9,
    categoryId: 4,
    word: 'Journey',
    translation: 'Perjalanan',
    pronunciation: '/ˈdʒɝː.ni/',
    example: 'Have a safe journey.',
  ),

  // Technology
  Vocabulary(
    id: 10,
    categoryId: 5,
    word: 'Device',
    translation: 'Perangkat',
    pronunciation: '/dɪˈvaɪs/',
    example: 'This device is very useful.',
  ),

  // Work
  Vocabulary(
    id: 11,
    categoryId: 6,
    word: 'Colleague',
    translation: 'Rekan kerja',
    pronunciation: '/ˈkɑː.liːɡ/',
    example: 'She is my colleague.',
  ),

  // Health
  Vocabulary(
    id: 12,
    categoryId: 7,
    word: 'Healthy',
    translation: 'Sehat',
    pronunciation: '/ˈhel.θi/',
    example: 'Eating vegetables is healthy.',
  ),

  // Nature
  Vocabulary(
    id: 13,
    categoryId: 8,
    word: 'Environment',
    translation: 'Lingkungan',
    pronunciation: '/ɪnˈvaɪ.rən.mənt/',
    example: 'We should protect the environment.',
  ),
];

// Pengelola favorit sementara
final ValueNotifier<Set<int>> favoriteVocabularyIds =
    ValueNotifier<Set<int>>({});