import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive/hive.dart';
import '../models/cue_card.dart';

final localStorageProvider = Provider((ref) => LocalStorageService());

class LocalStorageService {
  final Box _box = Hive.box('cue_cards_cache');

  void saveCard(CueCard card, String category) {
    // Add date to payload
    final data = card.toJson();
    data['saved_at'] = DateTime.now().toIso8601String();
    data['category'] = category; // override with manually selected
    
    _box.put(card.id, data);
  }

  List<CueCard> getSavedCards() {
    final List<CueCard> cards = [];
    for (var key in _box.keys) {
      final item = Map<String, dynamic>.from(_box.get(key) as Map);
      cards.add(CueCard.fromJson(item));
    }
    return cards;
  }
}
