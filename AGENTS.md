# OVERRIDE — 開発ルール（Antigravity / AIエージェント共通）

## プロジェクト概要
- OVERRIDE（割り込み数値改変カードバトル）: 2〜5人オンライン対応カードバトル
- 公開URL: https://whinata0531-art.github.io/override-game/
- リポジトリ: https://github.com/whinata0531-art/override-game
- 構成: 単一ファイル `index.html`（Tailwind CDN / Tone.js / PeerJS WebRTC P2P）
- ホスティング: GitHub Pages（main / root）。push すれば自動で公開版に反映される

## 開発の進め方
- 変更は `index.html` を直接編集する。ビルド工程はない（ブラウザで開けば動く）
- 動作確認: ローカルで index.html を開くか、`python3 -m http.server` で配信して確認
- オンライン対戦の確認は2つのブラウザ（またはスマホ＋PC）で部屋コード合流まで見る
- コミットは小さく、意味のある単位で。push 前に構文エラーがないか確認する
- **`main` へ push するたびに、`index.html` のタイトル画面右下のバージョン表記（`vX.Y`）を必ずインクリメントする**（直前の変更を反映する時も忘れない）

## 触るときの注意
- PeerJS の ICE 設定（`PEER_CONFIG`、TURNサーバー含む）を消さない。スマホ同士の接続に必須
- 部屋コードの Peer ID 形式 `override-card-game-2026-room-<4桁>` を変えると、旧版を開いている人と合流できなくなる
- ホスト権威型: ホストがターン進行・乱数・タイマーを管理し、ゲストには他人の手札を隠した状態を送る。この秘匿を壊さない
- localStorage はプロフィール名・アバター・戦績のみ。個人情報を保存しない
- カード追加は `CARD_DB` に1エントリ足し、割り込み効果は `applyOverrideCard`、防御は解決フェーズに対応を足す

## ゲーム仕様メモ
- モード: 友達と通信（2〜5人、空枠AI補充可）/ 1人＋AI / 端末回し（手札隠し幕付き）
- フェーズ: メイン（攻撃・補助）→ 割り込み（全員同時、×2/×3/博打×4/対象変更/盾破壊/÷2）→ 防御（反射・回避・軽減）→ 解決
- 脱落後も1回だけ「呪い介入」（威力×2 か ランダム転嫁）できる
