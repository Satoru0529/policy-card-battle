enum GamePhase {
  drawPhase('ドローフェーズ'),
  actionPhase('アクションフェーズ'),
  effectPhase('エフェクトフェーズ'),
  eventPhase('イベントフェーズ'),
  endPhase('エンドフェーズ');

  const GamePhase(this.label);
  final String label;
}
