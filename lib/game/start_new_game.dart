import 'package:flutter/widgets.dart';

import '../preferences_scope.dart';
import '../services/saved_game_service.dart';
import 'game_engine.dart';

/// Deal a new game, apply the saved difficulty, and persist it immediately.
Future<SavedGame?> startNewGame(BuildContext context) async {
  final preferences = PreferencesScope.maybeOf(context);
  if (!context.mounted) return null;
  final engine = GameEngine()..startNewGame();
  if (preferences != null) engine.difficulty = preferences.difficulty;
  final saved = SavedGame.capture(engine, engine.players.first.hand);
  await (await SavedGameService.open()).save(saved);
  return saved;
}
