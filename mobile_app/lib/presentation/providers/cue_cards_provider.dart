import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/cue_card.dart';

final cueCardsProvider = NotifierProvider<CueCardsNotifier, AsyncValue<List<CueCard>>>(() {
  return CueCardsNotifier();
});

class CueCardsNotifier extends Notifier<AsyncValue<List<CueCard>>> {
  @override
  AsyncValue<List<CueCard>> build() {
    _loadMockData();
    return const AsyncValue.loading();
  }

  void _loadMockData() async {
    await Future.delayed(const Duration(seconds: 1)); // Simulate network request
    
    final mockCards = [
      CueCard(
        id: '1',
        title: 'New AI Model Outperforms GPT-4 in Reasoning',
        summary: 'A new architecture developed by researchers achieves state-of-the-art results on several reasoning benchmarks, showing an efficient path forward without massive parameter scaling.',
        sourceUrl: 'https://arxiv.org',
        type: 'research_paper',
        category: 'Research',
        imageUrl: 'https://images.unsplash.com/photo-1620712943543-bcc4688e7485?auto=format&fit=crop&q=80',
      ),
      CueCard(
        id: '2',
        title: 'Trending: AutoGPT-Forge',
        summary: 'A widely starred repository providing a framework to build your own autonomous AI agents with ease, featuring memory management and tool integration.',
        sourceUrl: 'https://github.com',
        type: 'github_repo',
        category: 'Open Source',
        imageUrl: 'https://images.unsplash.com/photo-1555949963-ff9fe0c870eb?auto=format&fit=crop&q=80',
      ),
      CueCard(
        id: '3',
        title: 'The Future of AI Wearables',
        summary: 'Startups are moving beyond software and integrating LLMs directly into wearable devices, changing how we interact with technology on a daily basis.',
        sourceUrl: 'https://news.ycombinator.com',
        type: 'news',
        category: 'Hardware',
        imageUrl: 'https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&q=80',
      )
    ];

    state = AsyncValue.data(mockCards);
  }

  void removeCard(String id) {
    state.whenData((cards) {
      state = AsyncValue.data(cards.where((c) => c.id != id).toList());
    });
  }
}
