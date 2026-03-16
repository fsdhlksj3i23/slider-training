import 'package:get/get.dart';
import 'package:confetti/confetti.dart';
import 'package:collection/collection.dart';
import 'package:sliders_new/services/game_service.dart';

import 'dart:math';
import '../constants.dart';

class PuzzleBoardController extends GetxController {
  final RxList<int> board = <int>[].obs;
  late List<int> solvedBoard;
  static const emptyTileValue = 0;
  final GameService gameService = Get.find<GameService>();

  @override
  void onInit() {
    super.onInit();

    gameService.gridSize.listen((_) => newGame());
    newGame();
  }

  void newGame() {
    gameService.initializeGame();
    solvedBoard = _generateSolvedBoard();
    board.assignAll(solvedBoard);
    _shuffleBoard();
  }

  bool isMovable(int index) {
    int emptyIndex = board.indexOf(emptyTileValue);
    int row = index ~/ gameService.gridSize.value;
    int col = index % gameService.gridSize.value;
    int eRow = emptyIndex ~/ gameService.gridSize.value;
    int eCol = emptyIndex % gameService.gridSize.value;

    return (row - eRow).abs() + (col - eCol).abs() == 1;
  }

  void moveTile(int index) {
    if (!isMovable(index)) return;

    int emptyIndex = board.indexOf(emptyTileValue);
    board[emptyIndex] = board[index];
    board[index] = emptyTileValue;

    gameService.handleMove();
    _checkWin();
  }

  void _checkWin() {
    if (const ListEquality().equals(board, solvedBoard)) {
      gameService.winGame();
    }
  }

  void _shuffleBoard() {
    Random random = Random();
    int steps = gameService.gridSize.value * gameService.gridSize.value * gameService.gridSize.value;

    for (int i = 0; i < steps; i++) {
      List<int> movableTilesIndexes = _getMovableTilesIndexes();

      int movableTileIndex = movableTilesIndexes[random.nextInt(movableTilesIndexes.length)];
      int empty = board.indexOf(emptyTileValue);
      board[empty] = board[movableTileIndex];
      board[movableTileIndex] = emptyTileValue;
    }
    board.refresh();
  }

  List<int> _getMovableTilesIndexes() {
    List<int> movableTilesIndexes = [];

    for (int i = 0; i < board.length; i++) {
      if (isMovable(i)) movableTilesIndexes.add(i);
    }

    return movableTilesIndexes;
  }

  List<int> _generateSolvedBoard() {
    int totalTiles = gameService.gridSize.value * gameService.gridSize.value;
    return List.generate(totalTiles - 1, (i) => i + 1)
      ..add(emptyTileValue);
  }

  bool isGameWon() {
    return gameService.isGameWon.value;
  }

  int getBoardSize() {
    return gameService.gridSize.value;
  }

  int getRow(int index) => index ~/ gameService.gridSize.value;
  int getCol(int index) => index % gameService.gridSize.value;
}