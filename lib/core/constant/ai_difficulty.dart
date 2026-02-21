enum AiDifficulty {
  easy('イージー', '初心者向け。AIはランダムにカードをプレイします。'),
  normal('ノーマル', '中級者向け。AIは弱点を補強します。'),
  hard('ハード', '上級者向け。AIは最適な戦略を取ります。');

  const AiDifficulty(this.label, this.description);
  final String label;
  final String description;
}
