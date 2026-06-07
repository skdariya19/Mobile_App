import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:swipe_cards/swipe_cards.dart';

import '../providers/cue_cards_provider.dart';
import '../widgets/cue_card_widget.dart';
import '../widgets/rocket_animation_overlay.dart';
import '../widgets/dog_animation_overlay.dart';
import 'web_view_screen.dart';
import 'summary_detail_screen.dart';
import '../../data/models/cue_card.dart';

class ExploreScreen extends ConsumerStatefulWidget {
  const ExploreScreen({super.key});

  @override
  ConsumerState<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends ConsumerState<ExploreScreen> {
  MatchEngine? _matchEngine;
  List<SwipeItem> _swipeItems = [];
  bool _showRocket = false;
  bool _showDog = false;
  
  final StreamController<bool> _dogResumeController = StreamController<bool>.broadcast();

  void _initializeSwipeItems(List<CueCard> cards) {
    _swipeItems = cards.map((card) {
      return SwipeItem(
        content: card,
        nopeAction: () {
          ref.read(cueCardsProvider.notifier).removeCard(card.id);
        },
        likeAction: () {
          _handleSave(card);
        },
        superlikeAction: () {
          _handleOpenUrl(card);
        },
      );
    }).toList();

    _matchEngine = MatchEngine(swipeItems: _swipeItems);
  }

  void _handleSave(CueCard card) {
    setState(() => _showDog = true);
  }

  void _showCategoryDialog(CueCard card) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        String selectedCategory = 'Research';
        return AlertDialog(
          backgroundColor: Theme.of(context).cardColor,
          title: Text('SAVE TO CATEGORY', style: Theme.of(context).textTheme.displayMedium?.copyWith(fontSize: 18)),
          content: DropdownButtonFormField<String>(
            value: selectedCategory,
            dropdownColor: Theme.of(context).cardColor,
            items: ['Research', 'Open Source', 'News', 'Hardware'].map((c) {
              return DropdownMenuItem(value: c, child: Text(c, style: Theme.of(context).textTheme.bodyLarge));
            }).toList(),
            onChanged: (val) => selectedCategory = val!,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
                setState(() => _showDog = false); // Cancel animation
              },
              child: Text('CANCEL', style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.secondary),
              onPressed: () {
                Navigator.of(context).pop();
                _dogResumeController.add(true); // Resume dog animation
              },
              child: Text('OK', style: TextStyle(color: Theme.of(context).primaryColor)),
            ),
          ],
        );
      },
    );
  }

  void _handleOpenUrl(CueCard card) {
    setState(() => _showRocket = true);
    Future.delayed(const Duration(milliseconds: 1500), () {
      if (mounted) {
        Navigator.of(context).push(MaterialPageRoute(builder: (_) => WebViewScreen(url: card.sourceUrl)));
      }
    });
  }

  void _handleSummary(CueCard card) {
    Navigator.of(context).push(
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, __, ___) => SummaryDetailScreen(card: card),
      ),
    );
  }

  @override
  void dispose() {
    _dogResumeController.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cardsState = ref.watch(cueCardsProvider);

    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: cardsState.when(
                loading: () => const Center(child: CircularProgressIndicator(color: Color(0xFF8A0303))),
                error: (err, stack) => Center(child: Text('Error: \$err')),
                data: (cards) {
                  if (cards.isEmpty) {
                    return Center(child: Text('NO MORE CARDS', style: Theme.of(context).textTheme.displayMedium));
                  }

                  if (_matchEngine == null || _swipeItems.length != cards.length) {
                    _initializeSwipeItems(cards);
                  }

                  return Column(
                    children: [
                      Expanded(
                        child: SwipeCards(
                          matchEngine: _matchEngine!,
                          itemBuilder: (BuildContext context, int index) {
                            final card = _swipeItems[index].content;
                            return GestureDetector(
                              onVerticalDragEnd: (details) {
                                if (details.primaryVelocity != null && details.primaryVelocity! > 0) {
                                  _handleSummary(card);
                                }
                              },
                              child: Hero(
                                tag: 'card_hero_\${card.id}',
                                child: CueCardWidget(card: card),
                              ),
                            );
                          },
                          onStackFinished: () {},
                          itemChanged: (SwipeItem item, int index) {},
                          upSwipeAllowed: true,
                          fillSpace: true,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            
            if (_showRocket)
              Positioned.fill(
                child: RocketAnimationOverlay(
                  onComplete: () {
                    setState(() => _showRocket = false);
                  },
                ),
              ),
              
            if (_showDog)
              Positioned.fill(
                child: DogAnimationOverlay(
                  resumeStream: _dogResumeController.stream,
                  onPauseForCategory: () {
                    cardsState.whenData((cards) {
                       if (cards.isNotEmpty) _showCategoryDialog(cards.first);
                    });
                  },
                  onComplete: () {
                    setState(() => _showDog = false);
                    ref.read(cueCardsProvider.notifier).removeCard(_swipeItems.first.content.id);
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
